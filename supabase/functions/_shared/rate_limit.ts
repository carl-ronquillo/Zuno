import { type SupabaseClient } from "@supabase/supabase-js";

export type AiFeature = "estimate_food" | "coach_chat" | "workout_gen";

export interface AiControlConfig {
  photo_daily_cap: number;
  chat_daily_cap: number;
  provider_order: string[];
  ai_enabled: boolean;
}

export interface QuotaCheckResult {
  allowed: boolean;
  reason?: "ai_disabled" | "daily_cap_reached";
  used: number;
  limit: number;
  providerOrder: string[];
}

export async function checkAiQuota(
  service: SupabaseClient,
  userId: string,
  feature: AiFeature,
): Promise<QuotaCheckResult> {
  const { data: cfg } = await service
    .from("app_ai_config")
    .select("photo_daily_cap, chat_daily_cap, provider_order, ai_enabled")
    .eq("id", 1)
    .single();

  const config: AiControlConfig = (cfg as AiControlConfig | null) ?? {
    photo_daily_cap: 5,
    chat_daily_cap: 30,
    provider_order: ["openrouter", "groq", "cloudflare"],
    ai_enabled: true,
  };

  const limit = feature === "estimate_food" ? config.photo_daily_cap : config.chat_daily_cap;

  if (!config.ai_enabled) {
    return {
      allowed: false,
      reason: "ai_disabled",
      used: 0,
      limit,
      providerOrder: config.provider_order,
    };
  }

  const startOfUtcDay = new Date();
  startOfUtcDay.setUTCHours(0, 0, 0, 0);

  const { count } = await service
    .from("ai_usage")
    .select("id", { count: "exact", head: true })
    .eq("user_id", userId)
    .eq("feature", feature)
    .eq("succeeded", true)
    .gte("created_at", startOfUtcDay.toISOString());

  const used = count ?? 0;
  if (used >= limit) {
    return {
      allowed: false,
      reason: "daily_cap_reached",
      used,
      limit,
      providerOrder: config.provider_order,
    };
  }

  return {
    allowed: true,
    used,
    limit,
    providerOrder: config.provider_order,
  };
}

export async function recordAiUsage(
  service: SupabaseClient,
  entry: {
    userId: string;
    feature: AiFeature;
    provider: string;
    modelId?: string;
    succeeded: boolean;
    errorCode?: string;
    latencyMs?: number;
  },
): Promise<void> {
  await service.from("ai_usage").insert({
    user_id: entry.userId,
    feature: entry.feature,
    provider: entry.provider,
    model_id: entry.modelId ?? null,
    succeeded: entry.succeeded,
    error_code: entry.errorCode ?? null,
    latency_ms: entry.latencyMs ?? null,
  });
}
