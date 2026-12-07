import { z } from "zod";
import { requireApprovedUser } from "../_shared/auth.ts";
import { resolveProviderChain } from "../_shared/ai_providers.ts";
import { handlePreflight } from "../_shared/cors.ts";
import { errorResponse, jsonResponse, parseJsonWithZod } from "../_shared/http.ts";
import { checkAiQuota } from "../_shared/rate_limit.ts";
import { createServiceClient } from "../_shared/supabase.ts";

const CoachChatSchema = z.object({
  thread_id: z.string().uuid(),
  message: z.string().trim().min(1).max(4000),
});

Deno.serve(async (req: Request): Promise<Response> => {
  const preflight = handlePreflight(req);
  if (preflight) return preflight;
  if (req.method !== "POST") {
    return errorResponse(req, "method_not_allowed", "Method not allowed.", 405);
  }

  const auth = await requireApprovedUser(req);
  if (!auth.ok) return auth.response;

  const parsed = await parseJsonWithZod(req, CoachChatSchema, 16384);
  if (!parsed.ok) return parsed.response;

  const service = createServiceClient();

  // Verify thread ownership.
  const { data: thread } = await service
    .from("chat_threads")
    .select("id")
    .eq("id", parsed.data.thread_id)
    .eq("user_id", auth.profile.id)
    .is("deleted_at", null)
    .maybeSingle();

  if (!thread) {
    return errorResponse(req, "not_found", "Chat thread not found.", 404);
  }

  const quota = await checkAiQuota(service, auth.profile.id, "coach_chat");
  if (!quota.allowed) {
    const status = quota.reason === "ai_disabled" ? 503 : 429;
    return errorResponse(req, quota.reason ?? "quota_exceeded", "Daily chat limit reached.", status);
  }

  const chain = resolveProviderChain(quota.providerOrder, "chat");
  if (chain.length === 0) {
    return errorResponse(
      req,
      "providers_unconfigured",
      "Coach AI providers are not configured yet (wired in Phase 8).",
      501,
    );
  }

  // Phase 8 wires server-side training context, safety prompt, fallback inference, and storage.
  return jsonResponse(
    req,
    {
      status: "not_implemented",
      message: "Coach chat pipeline activates in Phase 8.",
      remaining_today: Math.max(0, quota.limit - quota.used),
    },
    501,
  );
});
