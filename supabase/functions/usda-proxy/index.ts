import { z } from "zod";
import { requireApprovedUser } from "../_shared/auth.ts";
import { handlePreflight } from "../_shared/cors.ts";
import { errorResponse, jsonResponse, parseJsonWithZod } from "../_shared/http.ts";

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
    return errorResponse(
      req,
      "usda_unconfigured",
      "USDA FoodData Central key is not configured.",
      503,
    );
  }

  // Phase 7 wires live USDA FoodData Central search, per-100g normalization, and foods cache upsert.
  return jsonResponse(
    req,
    {
      status: "not_implemented",
      message: "USDA search and cache upsert activates in Phase 7.",
      action: parsed.data.action,
    },
    501,
  );
});
