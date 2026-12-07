import { z } from "zod";
import { requireAuthenticatedProfile } from "../_shared/auth.ts";
import { handlePreflight } from "../_shared/cors.ts";
import { errorResponse, jsonResponse, parseJsonWithZod } from "../_shared/http.ts";
import { createServiceClient } from "../_shared/supabase.ts";

const DeleteAccountSchema = z.object({
  target_user_id: z.string().uuid().optional(),
  confirm: z.literal("DELETE"),
});

Deno.serve(async (req: Request): Promise<Response> => {
  const preflight = handlePreflight(req);
  if (preflight) return preflight;
  if (req.method !== "POST") {
    return errorResponse(req, "method_not_allowed", "Method not allowed.", 405);
  }

  const auth = await requireAuthenticatedProfile(req);
  if (!auth.ok) return auth.response;

  const parsed = await parseJsonWithZod(req, DeleteAccountSchema, 2048);
  if (!parsed.ok) return parsed.response;

  const requestedTarget = parsed.data.target_user_id ?? auth.profile.id;
  const isAdminDeletingOther =
    requestedTarget !== auth.profile.id &&
    auth.profile.role === "admin" &&
    auth.profile.status === "approved";

  if (requestedTarget !== auth.profile.id && !isAdminDeletingOther) {
    return errorResponse(req, "forbidden", "Cannot delete another user's account.", 403);
  }

  const service = createServiceClient();
  const { data: targetProfile } = await service
    .from("profiles")
    .select("id, role")
    .eq("id", requestedTarget)
    .maybeSingle();

  if (!targetProfile) {
    return errorResponse(req, "not_found", "Account not found.", 404);
  }
  if (targetProfile.role === "admin") {
    return errorResponse(req, "forbidden", "Admin account cannot be deleted via API.", 403);
  }

  // Delete all objects inside food-photos/<target_user_id>/ before cascading auth user.
  const { data: files } = await service.storage
    .from("food-photos")
    .list(requestedTarget, { limit: 1000 });
  if (files && files.length > 0) {
    const paths = files.map((f) => `${requestedTarget}/${f.name}`);
    await service.storage.from("food-photos").remove(paths);
  }

  const { error: deleteErr } = await service.auth.admin.deleteUser(requestedTarget);
  if (deleteErr) {
    return errorResponse(req, "delete_failed", "Failed to delete account.", 500);
  }

  if (isAdminDeletingOther) {
    await service.from("admin_audit_log").insert({
      admin_id: auth.profile.id,
      action: "delete_user_account",
      target_type: "profile",
      target_id: requestedTarget,
      details: {},
    });
  }

  return jsonResponse(req, { deleted: true });
});
