import { z } from "zod";
import { requireApprovedUser } from "../_shared/auth.ts";
import { handlePreflight } from "../_shared/cors.ts";
import {
  errorResponse,
  fetchWithTimeout,
  jsonResponse,
  parseJsonWithZod,
} from "../_shared/http.ts";
import { createServiceClient } from "../_shared/supabase.ts";

const UsdaProxySchema = z.discriminatedUnion("action", [
  z.object({
    action: z.literal("search"),
    query: z.string().trim().min(2).max(120),
    page_size: z.number().int().min(1).max(25).default(15),
  }),
  z.object({
    action: z.literal("detail"),
    fdc_id: z.number().int().positive(),
  }),
]);

interface UsdaNutrient {
  nutrientNumber?: string;
  nutrientId?: number;
  value?: number;
  amount?: number;
}

interface UsdaFoodRaw {
  fdcId: number;
  description: string;
  foodNutrients?: UsdaNutrient[];
}

function readNutrient(list: UsdaNutrient[] | undefined, numbers: string[]): number {
  if (!list) return 0;
  for (const n of list) {
    const num = String(n.nutrientNumber ?? n.nutrientId ?? "");
    if (numbers.includes(num)) {
      return Number(n.value ?? n.amount ?? 0) || 0;
    }
  }
  return 0;
}

function normalizeFood(raw: UsdaFoodRaw) {
  return {
    source: "usda",
    external_id: String(raw.fdcId),
    name: raw.description.trim(),
    cooking_method: "plain",
    kcal_per_100g: Math.max(0, Math.min(1000, readNutrient(raw.foodNutrients, ["208", "1008"]))),
    protein_per_100g: Math.max(0, Math.min(100, readNutrient(raw.foodNutrients, ["203", "1003"]))),
    carbs_per_100g: Math.max(0, Math.min(100, readNutrient(raw.foodNutrients, ["205", "1005"]))),
    fat_per_100g: Math.max(0, Math.min(100, readNutrient(raw.foodNutrients, ["204", "1004"]))),
    fiber_per_100g: Math.max(0, Math.min(100, readNutrient(raw.foodNutrients, ["291", "1079"]))),
    sodium_mg_per_100g: Math.max(0, readNutrient(raw.foodNutrients, ["307", "1093"])),
    household_measures: [],
  };
}

Deno.serve(async (req: Request): Promise<Response> => {
  const preflight = handlePreflight(req);
  if (preflight) return preflight;
  if (req.method !== "POST") {
    return errorResponse(req, "method_not_allowed", "Method not allowed.", 405);
  }

  const auth = await requireApprovedUser(req);
  if (!auth.ok) return auth.response;

  const parsed = await parseJsonWithZod(req, UsdaProxySchema, 4096);
  if (!parsed.ok) return parsed.response;

  const apiKey = Deno.env.get("USDA_API_KEY")?.trim();
  if (!apiKey) {
    return errorResponse(req, "usda_unconfigured", "USDA API key is not configured.", 503);
  }

  const service = createServiceClient();

  if (parsed.data.action === "search") {
    const url = new URL("https://api.nal.usda.gov/fdc/v1/foods/search");
    url.searchParams.set("api_key", apiKey);
    url.searchParams.set("query", parsed.data.query);
    url.searchParams.set("pageSize", String(parsed.data.page_size));
    url.searchParams.set("dataType", "Foundation,SR Legacy,Survey (FNDDS)");

    const resp = await fetchWithTimeout(url.toString(), { method: "GET" }, 12_000);
    if (!resp.ok) {
      return errorResponse(req, "usda_upstream_error", "Food lookup service unavailable.", 502);
    }

    const body = (await resp.json()) as { foods?: UsdaFoodRaw[] };
    const normalized = (body.foods ?? []).map(normalizeFood);

    if (normalized.length > 0) {
      await service
        .from("foods")
        .upsert(normalized, { onConflict: "source,external_id" });
    }

    const { data: stored } = await service
      .from("foods")
      .select("id, source, external_id, name, cooking_method, kcal_per_100g, protein_per_100g, carbs_per_100g, fat_per_100g, fiber_per_100g, sodium_mg_per_100g")
      .eq("source", "usda")
      .in("external_id", normalized.map((x) => x.external_id));

    return jsonResponse(req, { items: stored ?? normalized });
  }

  const url = `https://api.nal.usda.gov/fdc/v1/food/${parsed.data.fdc_id}?api_key=${encodeURIComponent(apiKey)}`;
  const resp = await fetchWithTimeout(url, { method: "GET" }, 12_000);
  if (!resp.ok) {
    return errorResponse(req, "usda_upstream_error", "Food detail lookup failed.", 502);
  }
  const raw = (await resp.json()) as UsdaFoodRaw;
  const item = normalizeFood(raw);
  await service.from("foods").upsert([item], { onConflict: "source,external_id" });
  return jsonResponse(req, { item });
});
