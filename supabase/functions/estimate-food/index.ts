import { z } from "zod";
import { requireApprovedUser } from "../_shared/auth.ts";
import { resolveProviderChain } from "../_shared/ai_providers.ts";
import { handlePreflight } from "../_shared/cors.ts";
import { errorResponse, jsonResponse, parseJsonWithZod } from "../_shared/http.ts";
import { checkAiQuota } from "../_shared/rate_limit.ts";
import { createServiceClient } from "../_shared/supabase.ts";

const EstimateFoodSchema = z.object({
  storage_path: z.string().min(5).max(300),
});

const MAX_PHOTO_BYTES = 5 * 1024 * 1024;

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
    return errorResponse(req, quota.reason ?? "quota_exceeded", "Daily photo limit reached.", status);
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
    return errorResponse(req, "unsupported_media", "Only JPEG and WebP photos are accepted.", 415);
  }

  const chain = resolveProviderChain(quota.providerOrder, "vision");
  if (chain.length === 0) {
    return errorResponse(
      req,
      "providers_unconfigured",
      "Vision providers are not configured yet (wired in Phase 8).",
      501,
    );
  }

  // Phase 8 wires provider vision calls, JSON schema validation + retry, and usage logging.
  return jsonResponse(
    req,
    {
      status: "not_implemented",
      message: "Vision inference pipeline activates in Phase 8.",
      mime,
      bytes: bytes.byteLength,
      remaining_today: Math.max(0, quota.limit - quota.used),
    },
    501,
  );
});
