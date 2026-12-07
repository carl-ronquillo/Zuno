import { z } from "zod";
import { requireAdmin } from "../_shared/auth.ts";
import { handlePreflight } from "../_shared/cors.ts";
import {
  errorResponse,
  fetchWithTimeout,
  jsonResponse,
  parseJsonWithZod,
} from "../_shared/http.ts";
import { createServiceClient } from "../_shared/supabase.ts";

const NotifyDecisionSchema = z.object({
  user_id: z.string().uuid(),
  decision: z.enum(["approved", "rejected"]),
  reason: z.string().trim().max(500).optional(),
});

Deno.serve(async (req: Request): Promise<Response> => {
  const preflight = handlePreflight(req);
  if (preflight) return preflight;
  if (req.method !== "POST") {
    return errorResponse(req, "method_not_allowed", "Method not allowed.", 405);
  }

  const admin = await requireAdmin(req);
  if (!admin.ok) return admin.response;

  const parsed = await parseJsonWithZod(req, NotifyDecisionSchema, 4096);
  if (!parsed.ok) return parsed.response;

  const brevoKey = Deno.env.get("BREVO_API_KEY")?.trim();
  const senderEmail = Deno.env.get("BREVO_SENDER_EMAIL")?.trim();
  const senderName = Deno.env.get("BREVO_SENDER_NAME")?.trim() || "Zuno";

  if (!brevoKey || !senderEmail) {
    return errorResponse(req, "email_unconfigured", "Email provider is not configured.", 503);
  }

  const service = createServiceClient();
  const { data: target } = await service
    .from("profiles")
    .select("email, name, role")
    .eq("id", parsed.data.user_id)
    .maybeSingle();

  if (!target || target.role === "admin") {
    return errorResponse(req, "not_found", "Target user not found.", 404);
  }

  const isApproved = parsed.data.decision === "approved";
  const subject = isApproved
    ? "Your Zuno account is approved"
    : "Update on your Zuno registration";

  const reasonLine = parsed.data.reason
    ? `\n\nReason: ${parsed.data.reason}`
    : "";
  const textContent = isApproved
    ? `Hi ${target.name},\n\nYour Zuno account is approved. Open Zuno and sign in with your username to finish onboarding.\n\nZuno`
    : `Hi ${target.name},\n\nYour Zuno registration was not approved.${reasonLine}\n\nZuno`;

  const resp = await fetchWithTimeout(
    "https://api.brevo.com/v3/smtp/email",
    {
      method: "POST",
      headers: {
        "api-key": brevoKey,
        "Content-Type": "application/json",
        Accept: "application/json",
      },
      body: JSON.stringify({
        sender: { email: senderEmail, name: senderName },
        to: [{ email: target.email, name: target.name }],
        subject,
        textContent,
      }),
    },
    10_000,
  );

  if (!resp.ok) {
    return errorResponse(req, "email_send_failed", "Failed to send decision email.", 502);
  }

  return jsonResponse(req, { sent: true, decision: parsed.data.decision });
});
