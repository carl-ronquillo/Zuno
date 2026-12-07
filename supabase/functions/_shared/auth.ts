import { createAnonClient, createServiceClient } from "./supabase.ts";
import { constantTimeEqual, errorResponse } from "./http.ts";

export interface AuthenticatedProfile {
  id: string;
  username: string;
  role: "user" | "admin";
  status: "pending" | "approved" | "rejected" | "suspended";
}

export async function requireAuthenticatedProfile(
  req: Request,
): Promise<{ ok: true; profile: AuthenticatedProfile } | { ok: false; response: Response }> {
  const authHeader = req.headers.get("authorization");
  if (!authHeader || !authHeader.toLowerCase().startsWith("bearer ")) {
    return {
      ok: false,
      response: errorResponse(req, "unauthorized", "Authentication required.", 401),
    };
  }

  const userClient = createAnonClient(authHeader);
  const { data: userData, error: userErr } = await userClient.auth.getUser();
  if (userErr || !userData.user) {
    return {
      ok: false,
      response: errorResponse(req, "unauthorized", "Invalid or expired session.", 401),
    };
  }

  const service = createServiceClient();
  const { data: profile, error: profErr } = await service
    .from("profiles")
    .select("id, username, role, status")
    .eq("id", userData.user.id)
    .maybeSingle();

  if (profErr || !profile) {
    return {
      ok: false,
      response: errorResponse(req, "forbidden", "Account unavailable.", 403),
    };
  }

  return { ok: true, profile: profile as AuthenticatedProfile };
}

export async function requireApprovedUser(
  req: Request,
): Promise<{ ok: true; profile: AuthenticatedProfile } | { ok: false; response: Response }> {
  const res = await requireAuthenticatedProfile(req);
  if (!res.ok) {
    return res;
  }
  if (res.profile.status !== "approved") {
    return {
      ok: false,
      response: errorResponse(req, "account_not_approved", "Account is not approved.", 403),
    };
  }
  return res;
}

export async function requireAdmin(
  req: Request,
): Promise<{ ok: true; profile: AuthenticatedProfile } | { ok: false; response: Response }> {
  const res = await requireApprovedUser(req);
  if (!res.ok) {
    return res;
  }
  if (res.profile.role !== "admin") {
    return {
      ok: false,
      response: errorResponse(req, "forbidden", "Admin access required.", 403),
    };
  }
  return res;
}

export function requireCronSecret(req: Request): boolean {
  const expected = Deno.env.get("PURGE_CRON_SECRET")?.trim();
  const provided = req.headers.get("x-cron-secret")?.trim();
  if (!expected || !provided) {
    return false;
  }
  return constantTimeEqual(expected, provided);
}
