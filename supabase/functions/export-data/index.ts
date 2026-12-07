import { requireApprovedUser } from "../_shared/auth.ts";
import { handlePreflight } from "../_shared/cors.ts";
import { errorResponse, jsonResponse } from "../_shared/http.ts";
import { createServiceClient } from "../_shared/supabase.ts";

Deno.serve(async (req: Request): Promise<Response> => {
  const preflight = handlePreflight(req);
  if (preflight) return preflight;
  if (req.method !== "POST") {
    return errorResponse(req, "method_not_allowed", "Method not allowed.", 405);
  }

  const auth = await requireApprovedUser(req);
  if (!auth.ok) return auth.response;

  const service = createServiceClient();
  const uid = auth.profile.id;

  // Explicit column selects only (Security Checklist #17).
  const [profile, settings, bodyMetrics, plans, sessions, meals, checkins] =
    await Promise.all([
      service
        .from("profiles")
        .select("username, name, email, address, status, terms_version, terms_accepted_at, created_at")
        .eq("id", uid)
        .maybeSingle(),
      service
        .from("user_settings")
        .select("preferred_name, birth_year, sex, height_cm, goal, unit_system, default_rest_sec, calorie_target_kcal, protein_target_g, fat_target_g, carbs_target_g, updated_at")
        .eq("user_id", uid)
        .is("deleted_at", null)
        .maybeSingle(),
      service
        .from("body_metrics")
        .select("recorded_on, weight_kg, waist_cm, neck_cm, hip_cm, manual_body_fat_pct, navy_body_fat_pct, notes")
        .eq("user_id", uid)
        .is("deleted_at", null),
      service
        .from("plans")
        .select("id, name, split_type, is_active, days_per_week, created_at")
        .eq("user_id", uid)
        .is("deleted_at", null),
      service
        .from("workout_sessions")
        .select("id, title, session_type, status, started_at, ended_at, duration_sec, total_volume_kg, pr_count, notes")
        .eq("user_id", uid)
        .is("deleted_at", null),
      service
        .from("meal_logs")
        .select("id, logged_on, meal_type, is_photo_estimate, notes")
        .eq("user_id", uid)
        .is("deleted_at", null),
      service
        .from("weekly_checkins")
        .select("week_start, weight_kg, waist_cm, sleep_score, energy_score, soreness_score, stress_score, adherence_pct, avg_calories_kcal")
        .eq("user_id", uid)
        .is("deleted_at", null),
    ]);

  return jsonResponse(req, {
    exported_at: new Date().toISOString(),
    profile: profile.data,
    settings: settings.data,
    body_metrics: bodyMetrics.data ?? [],
    plans: plans.data ?? [],
    workout_sessions: sessions.data ?? [],
    meal_logs: meals.data ?? [],
    weekly_checkins: checkins.data ?? [],
  });
});
