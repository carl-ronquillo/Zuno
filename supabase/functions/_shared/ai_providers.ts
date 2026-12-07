// Provider configuration resolved strictly from environment variables.
// Never hardcode model IDs in code (AGENTS.md).

export type AiProviderName = "openrouter" | "groq" | "cloudflare";

export interface ProviderRuntimeConfig {
  provider: AiProviderName;
  apiKey: string;
  modelId: string;
  accountId?: string;
}

export function resolveProviderChain(
  order: string[],
  modality: "vision" | "chat",
): ProviderRuntimeConfig[] {
  const resolved: ProviderRuntimeConfig[] = [];

  for (const raw of order) {
    if (raw === "openrouter") {
      const apiKey = Deno.env.get("OPENROUTER_API_KEY")?.trim();
      const modelId = Deno.env.get(
        modality === "vision" ? "OPENROUTER_VISION_MODEL" : "OPENROUTER_CHAT_MODEL",
      )?.trim();
      if (apiKey && modelId) {
        resolved.push({ provider: "openrouter", apiKey, modelId });
      }
    } else if (raw === "groq") {
      const apiKey = Deno.env.get("GROQ_API_KEY")?.trim();
      const modelId = Deno.env.get(
        modality === "vision" ? "GROQ_VISION_MODEL" : "GROQ_CHAT_MODEL",
      )?.trim();
      if (apiKey && modelId) {
        resolved.push({ provider: "groq", apiKey, modelId });
      }
    } else if (raw === "cloudflare") {
      const apiKey = Deno.env.get("CLOUDFLARE_API_TOKEN")?.trim();
      const accountId = Deno.env.get("CLOUDFLARE_ACCOUNT_ID")?.trim();
      const modelId = Deno.env.get(
        modality === "vision" ? "CLOUDFLARE_VISION_MODEL" : "CLOUDFLARE_CHAT_MODEL",
      )?.trim();
      if (apiKey && accountId && modelId) {
        resolved.push({ provider: "cloudflare", apiKey, accountId, modelId });
      }
    }
  }

  return resolved;
}
