import nodemailer from "nodemailer";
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

function sanitizeHeaderValue(value: string): string {
  return value.replace(/[\r\n"]/g, " ").trim();
}

async function sendViaSmtp(opts: {
  host: string;
  port: number;
  user: string;
  pass: string;
  senderEmail: string;
  senderName: string;
  toEmail: string;
  toName: string;
  subject: string;
  text: string;
}): Promise<void> {
  const sendWithPort = async (port: number) => {
    const transporter = nodemailer.createTransport({
      host: opts.host,
      port,
      secure: port === 465,
      requireTLS: port === 587,
      auth: { user: opts.user, pass: opts.pass },
      connectionTimeout: 10_000,
      greetingTimeout: 10_000,
      socketTimeout: 15_000,
    });
    await transporter.sendMail({
      from: `"${sanitizeHeaderValue(opts.senderName)}" <${opts.senderEmail}>`,
      to: `"${sanitizeHeaderValue(opts.toName)}" <${opts.toEmail}>`,
      subject: sanitizeHeaderValue(opts.subject),
      text: opts.text,
    });
  };

  try {
    await sendWithPort(opts.port);
  } catch (err) {
    // Gmail supports implicit TLS on 465 if STARTTLS on 587 hits edge socket limits.
    if (opts.host === "smtp.gmail.com" && opts.port === 587) {
      await sendWithPort(465);
      return;
    }
    throw err;
  }
}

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

  const smtpHost = Deno.env.get("SMTP_HOST")?.trim();
  const smtpPort = Number(Deno.env.get("SMTP_PORT")?.trim() || "587");
  const smtpUser = Deno.env.get("SMTP_USER")?.trim();
  const smtpPass = Deno.env.get("SMTP_PASS")?.trim();
  const smtpSenderEmail = Deno.env.get("SMTP_SENDER_EMAIL")?.trim() || smtpUser;
  const smtpSenderName = Deno.env.get("SMTP_SENDER_NAME")?.trim() || "Zuno";

  const brevoKey = Deno.env.get("BREVO_API_KEY")?.trim();
  const brevoSenderEmail = Deno.env.get("BREVO_SENDER_EMAIL")?.trim();
  const brevoSenderName = Deno.env.get("BREVO_SENDER_NAME")?.trim() || "Zuno";

  const hasSmtp = Boolean(smtpHost && smtpUser && smtpPass && smtpSenderEmail);
  const hasBrevo = Boolean(brevoKey && brevoSenderEmail);

  if (!hasSmtp && !hasBrevo) {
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

  if (hasSmtp) {
    try {
      await sendViaSmtp({
        host: smtpHost!,
        port: Number.isFinite(smtpPort) ? smtpPort : 587,
        user: smtpUser!,
        pass: smtpPass!,
        senderEmail: smtpSenderEmail!,
        senderName: smtpSenderName,
        toEmail: target.email,
        toName: target.name,
        subject,
        text: textContent,
      });
      return jsonResponse(req, {
        sent: true,
        transport: "smtp",
        decision: parsed.data.decision,
      });
    } catch {
      return errorResponse(req, "email_send_failed", "Failed to send decision email via SMTP.", 502);
    }
  }

  const resp = await fetchWithTimeout(
    "https://api.brevo.com/v3/smtp/email",
    {
      method: "POST",
      headers: {
        "api-key": brevoKey!,
        "Content-Type": "application/json",
        Accept: "application/json",
      },
      body: JSON.stringify({
        sender: { email: brevoSenderEmail!, name: brevoSenderName },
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

  return jsonResponse(req, {
    sent: true,
    transport: "brevo",
    decision: parsed.data.decision,
  });
});
