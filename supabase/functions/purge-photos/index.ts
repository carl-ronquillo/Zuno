import { requireCronSecret } from "../_shared/auth.ts";
import { handlePreflight } from "../_shared/cors.ts";
import { errorResponse, jsonResponse } from "../_shared/http.ts";
import { createServiceClient } from "../_shared/supabase.ts";

const BATCH_LIMIT = 200;

Deno.serve(async (req: Request): Promise<Response> => {
  const preflight = handlePreflight(req);
  if (preflight) return preflight;
  if (req.method !== "POST") {
    return errorResponse(req, "method_not_allowed", "Method not allowed.", 405);
  }

  if (!requireCronSecret(req)) {
    return errorResponse(req, "unauthorized", "Unauthorized cron caller.", 401);
  }

  const service = createServiceClient();
  const nowIso = new Date().toISOString();

  const { data: expiredRows, error: queryErr } = await service
    .from("food_photos")
    .select("id, storage_path")
    .lte("expires_at", nowIso)
    .is("purged_at", null)
    .limit(BATCH_LIMIT);

  if (queryErr) {
    return errorResponse(req, "query_failed", "Failed to query expired photos.", 500);
  }

  const rows = expiredRows ?? [];
  if (rows.length === 0) {
    return jsonResponse(req, { purged: 0, checked_at: nowIso });
  }

  const paths = rows.map((r) => r.storage_path as string);
  const { error: removeErr } = await service.storage
    .from("food-photos")
    .remove(paths);

  if (removeErr) {
    return errorResponse(req, "storage_delete_failed", "Failed to purge storage objects.", 500);
  }

  // Meal logs and meal items stay forever; only the raw photo is purged.
  const ids = rows.map((r) => r.id as string);
  const { error: updateErr } = await service
    .from("food_photos")
    .update({ purged_at: nowIso })
    .in("id", ids);

  if (updateErr) {
    return errorResponse(req, "db_update_failed", "Objects deleted but metadata update failed.", 500);
  }

  return jsonResponse(req, {
    purged: ids.length,
    checked_at: nowIso,
  });
});
