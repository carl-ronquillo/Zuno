import { z } from "zod";
import { handlePreflight } from "../_shared/cors.ts";
import {
  errorResponse,
  jsonResponse,
  parseJsonWithZod,
  sha256Hex,
} from "../_shared/http.ts";
import { createAnonClient, createServiceClient } from "../_shared/supabase.ts";

const LoginSchema = z.object({
  username: z.string().trim().regex(/^[a-zA-Z0-9_]{3,30}$/),
  password: z.string().min(1).max(200),
});

const MAX_FAILURES = 5;
const LOCKOUT_MINUTES = 15;

function extractClientIp(req: Request): string {
  const xff = req.headers.get("x-forwarded-for");
  if (xff) {
    return xff.split(",")[0].trim();
  }
  return req.headers.get("cf-connecting-ip") ?? req.headers.get("x-real-ip") ?? "unknown";
}

Deno.serve(async (req: Request): Promise<Response> => {
  const preflight = handlePreflight(req);
  if (preflight) return preflight;
  if (req.method !== "POST") {
    return errorResponse(req, "method_not_allowed", "Method not allowed.", 405);
  }

  const parsed = await parseJsonWithZod(req, LoginSchema, 4096);
  if (!parsed.ok) return parsed.response;

  const { username, password } = parsed.data;
  const service = createServiceClient();
  const salt = Deno.env.get("LOGIN_IP_SALT") ?? "zuno-ip-lockout";
  const ipHash = await sha256Hex(`${salt}:${extractClientIp(req)}`);
  const windowStart = new Date(Date.now() - LOCKOUT_MINUTES * 60_000).toISOString();

  // Check lockout window for username + IP pair.
  const { count: recentFailures } = await service
    .from("login_attempts")
    .select("id", { count: "exact", head: true })
    .eq("username", username)
    .eq("ip_hash", ipHash)
    .eq("succeeded", false)
    .gte("attempted_at", windowStart);

  if ((recentFailures ?? 0) >= MAX_FAILURES) {
    return errorResponse(
      req,
      "rate_limited",
      "Too many failed attempts. Wait 15 minutes and try again.",
      429,
    );
  }

  // Resolve email by username server-side without revealing existence.
  const { data: profile } = await service
    .from("profiles")
    .select("id, username, email, role, status, reject_reason")
    .eq("username", username)
    .maybeSingle();

  if (!profile) {
    await service.from("login_attempts").insert({
      username,
      ip_hash: ipHash,
      succeeded: false,
    });
    return errorResponse(req, "invalid_credentials", "Invalid username or password.", 401);
  }

  const anon = createAnonClient();
  const { data: authData, error: authErr } = await anon.auth.signInWithPassword({
    email: profile.email,
    password,
  });

  if (authErr || !authData.session) {
    await service.from("login_attempts").insert({
      username,
      ip_hash: ipHash,
      succeeded: false,
    });
    return errorResponse(req, "invalid_credentials", "Invalid username or password.", 401);
  }

  await service.from("login_attempts").insert({
    username,
    ip_hash: ipHash,
    succeeded: true,
  });

  // Password is valid. Enforce account status server-side.
  if (profile.status === "pending") {
    return jsonResponse(
      req,
      {
        status: "pending",
        role: profile.role,
        session: authData.session,
        message: "Account is waiting for admin approval.",
      },
      200,
    );
  }

  if (profile.status === "rejected") {
    return jsonResponse(
      req,
      {
        status: "rejected",
        reject_reason: profile.reject_reason ?? "Registration was not approved.",
        message: "Registration was rejected.",
      },
      403,
    );
  }

  if (profile.status === "suspended") {
    return jsonResponse(
      req,
      {
        status: "suspended",
        message: "This account is suspended. Sync and login are disabled.",
      },
      403,
    );
  }

  return jsonResponse(req, {
    status: "approved",
    role: profile.role,
    username: profile.username,
    session: authData.session,
  });
});
