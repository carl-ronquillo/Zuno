import { encodeBase64 } from "jsr:@std/encoding/base64";
import { z } from "zod";
import { requireApprovedUser } from "../_shared/auth.ts";
import { type ProviderRuntimeConfig, resolveProviderChain } from "../_shared/ai_providers.ts";
import { handlePreflight } from "../_shared/cors.ts";
import {
  errorResponse,
  fetchWithTimeout,
  jsonResponse,
  parseJsonWithZod,
} from "../_shared/http.ts";
import { checkAiQuota, recordAiUsage } from "../_shared/rate_limit.ts";
import { createServiceClient } from "../_shared/supabase.ts";

const EstimateFoodSchema = z.object({
  storage_path: z.string().min(5).max(300),
});

const VisionOutputSchema = z.object({
  items: z.array(
    z.object({
      name: z.string().min(1).max(120),
      cooking_method: z.string().min(1).max(40).default("plain"),
      estimated_grams: z.number().min(5).max(3000),
      confidence: z.enum(["high", "medium", "low"]).default("medium"),
    }),
  ).min(1).max(15),
});

const MAX_PHOTO_BYTES = 5 * 1024 * 1024;
const VISION_PROMPT =
  'Identify each visible food item on this plate. Return ONLY strict JSON matching {"items":[{"name":"string","cooking_method":"grilled|fried|boiled|braised|baked|sauteed|plain","estimated_grams":150,"confidence":"high|medium|low"}]}. Do not include calories or markdown fences.';

function detectImageMime(bytes: Uint8Array): "image/jpeg" | "image/webp" | null {
  if (bytes.length >= 3 && bytes[0] === 0xff && bytes[1] === 0xd8 && bytes[2] === 0xff) {
    return "image/jpeg";
  }
  if (
    bytes.length >= 12 &&
    bytes[0] === 0x52 && bytes[1] === 0x49 && bytes[2] === 0x46 && bytes[3] === 0x46 &&
    bytes[8] === 0x57 && bytes[9] === 0x45 && bytes[10] === 0x42 && bytes[11] === 0x50
  ) {
    return "image/webp";
  }
  return null;
}

async function callVisionProvider(
  cfg: ProviderRuntimeConfig,
  mime: string,
  b64: string,
): Promise<string> {
  const dataUrl = `data:${mime};base64,${b64}`;

  if (cfg.provider === "cloudflare") {
    const url = `https://api.cloudflare.com/client/v4/accounts/${cfg.accountId}/ai/run/${cfg.modelId}`;
    const res = await fetchWithTimeout(
      url,
      {
        method: "POST",
        headers: {
          Authorization: `Bearer ${cfg.apiKey}`,
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          messages: [
            {
              role: "user",
              content: [
                { type: "text", text: VISION_PROMPT },
                { type: "image_url", image_url: { url: dataUrl } },
              ],
            },
          ],
          max_tokens: 600,
        }),
      },
      20_000,
    );
    if (!res.ok) throw new Error(`HTTP_${res.status}`);
    const body = (await res.json()) as { result?: { response?: string } };
    return body.result?.response ?? "";
  }

  const endpoint = cfg.provider === "openrouter"
    ? "https://openrouter.ai/api/v1/chat/completions"
    : "https://api.groq.com/openai/v1/chat/completions";

  const res = await fetchWithTimeout(
    endpoint,
    {
      method: "POST",
      headers: {
        Authorization: `Bearer ${cfg.apiKey}`,
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        model: cfg.modelId,
        temperature: 0.1,
        max_tokens: 600,
        messages: [
          {
            role: "user",
            content: [
              { type: "text", text: VISION_PROMPT },
              { type: "image_url", image_url: { url: dataUrl } },
            ],
          },
        ],
      }),
    },
    22_000,
  );
  if (!res.ok) throw new Error(`HTTP_${res.status}`);
  const body = (await res.json()) as {
    choices?: Array<{ message?: { content?: string } }>;
  };
  return body.choices?.[0]?.message?.content ?? "";
}

function extractJsonObject(raw: string): unknown {
  const start = raw.indexOf("{");
  const end = raw.lastIndexOf("}");
  if (start === -1 || end === -1 || end <= start) return null;
  return JSON.parse(raw.slice(start, end + 1));
}

Deno.serve(async (req: Request): Promise<Response> => {
  const preflight = handlePreflight(req);
  if (preflight) return preflight;
  if (req.method !== "POST") {
    return errorResponse(req, "method_not_allowed", "Method not allowed.", 405);
  }

  const auth = await requireApprovedUser(req);
  if (!auth.ok) return auth.response;

  const parsed = await parseJsonWithZod(req, EstimateFoodSchema, 4096);
  if (!parsed.ok) return parsed.response;

  const { storage_path: storagePath } = parsed.data;
  if (!storagePath.startsWith(`${auth.profile.id}/`) || storagePath.includes("..")) {
    return errorResponse(req, "forbidden_path", "Invalid photo path.", 403);
  }

  const service = createServiceClient();
  const quota = await checkAiQuota(service, auth.profile.id, "estimate_food");
  if (!quota.allowed) {
    const status = quota.reason === "ai_disabled" ? 503 : 429;
    return errorResponse(req, quota.reason ?? "quota_exceeded", "Daily photo estimate cap reached.", status);
  }

  const { data: blob, error: dlErr } = await service.storage
    .from("food-photos")
    .download(storagePath);
  if (dlErr || !blob) {
    return errorResponse(req, "not_found", "Photo not found.", 404);
  }

  const bytes = new Uint8Array(await blob.arrayBuffer());
  if (bytes.byteLength === 0 || bytes.byteLength > MAX_PHOTO_BYTES) {
    return errorResponse(req, "invalid_file", "Photo must be 5 MB or smaller.", 400);
  }
  const mime = detectImageMime(bytes);
  if (!mime) {
    return errorResponse(req, "unsupported_media", "Only JPEG and WebP images are allowed.", 415);
  }

  const chain = resolveProviderChain(quota.providerOrder, "vision");
  if (chain.length === 0) {
    return errorResponse(req, "providers_unconfigured", "No vision provider configured.", 503);
  }

  const b64 = encodeBase64(bytes);

  for (const cfg of chain) {
    for (let attempt = 0; attempt < 2; attempt++) {
      const t0 = Date.now();
      try {
        const raw = await callVisionProvider(cfg, mime, b64);
        const candidate = VisionOutputSchema.safeParse(extractJsonObject(raw));
        if (!candidate.success) {
          if (attempt === 0) continue; // retry once on schema mismatch
          await recordAiUsage(service, {
            userId: auth.profile.id,
            feature: "estimate_food",
            provider: cfg.provider,
            modelId: cfg.modelId,
            succeeded: false,
            errorCode: "invalid_schema",
            latencyMs: Date.now() - t0,
          });
          break;
        }

        await recordAiUsage(service, {
          userId: auth.profile.id,
          feature: "estimate_food",
          provider: cfg.provider,
          modelId: cfg.modelId,
          succeeded: true,
          latencyMs: Date.now() - t0,
        });

        await service.from("food_photos").upsert({
          user_id: auth.profile.id,
          storage_path: storagePath,
          mime_type: mime,
          size_bytes: bytes.byteLength,
          ai_raw_items: candidate.data.items,
        }, { onConflict: "storage_path" });

        return jsonResponse(req, {
          items: candidate.data.items,
          provider: cfg.provider,
          remaining_today: Math.max(0, quota.limit - quota.used - 1),
        });
      } catch (err) {
        await recordAiUsage(service, {
          userId: auth.profile.id,
          feature: "estimate_food",
          provider: cfg.provider,
          modelId: cfg.modelId,
          succeeded: false,
          errorCode: err instanceof Error ? err.message.slice(0, 40) : "provider_error",
          latencyMs: Date.now() - t0,
        });
        break; // fall back to next provider
      }
    }
  }

  return errorResponse(req, "ai_unavailable", "Vision estimation is temporarily unavailable. Try again shortly.", 503);
});
