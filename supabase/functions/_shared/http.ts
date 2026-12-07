import { type ZodType } from "zod";
import { corsHeadersFor } from "./cors.ts";

export function jsonResponse(
  req: Request,
  body: Record<string, unknown>,
  status = 200,
): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: {
      ...corsHeadersFor(req),
      "Content-Type": "application/json; charset=utf-8",
    },
  });
}

export function errorResponse(
  req: Request,
  code: string,
  message: string,
  status: number,
): Response {
  return jsonResponse(req, { error: { code, message } }, status);
}

export async function parseJsonWithZod<T>(
  req: Request,
  schema: ZodType<T>,
  maxBytes = 65536,
): Promise<{ ok: true; data: T } | { ok: false; response: Response }> {
  const contentLength = Number(req.headers.get("content-length") ?? "0");
  if (contentLength > maxBytes) {
    return {
      ok: false,
      response: errorResponse(req, "payload_too_large", "Request body too large.", 413),
    };
  }

  let raw: unknown;
  try {
    const text = await req.text();
    if (text.length > maxBytes) {
      return {
        ok: false,
        response: errorResponse(req, "payload_too_large", "Request body too large.", 413),
      };
    }
    raw = JSON.parse(text);
  } catch {
    return {
      ok: false,
      response: errorResponse(req, "invalid_json", "Invalid JSON payload.", 400),
    };
  }

  const parsed = schema.safeParse(raw);
  if (!parsed.success) {
    return {
      ok: false,
      response: errorResponse(req, "validation_error", "Invalid request parameters.", 400),
    };
  }
  return { ok: true, data: parsed.data };
}

export async function fetchWithTimeout(
  url: string,
  init: RequestInit,
  timeoutMs = 15000,
): Promise<Response> {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), timeoutMs);
  try {
    return await fetch(url, { ...init, signal: controller.signal });
  } finally {
    clearTimeout(timer);
  }
}

export async function sha256Hex(input: string): Promise<string> {
  const data = new TextEncoder().encode(input);
  const digest = await crypto.subtle.digest("SHA-256", data);
  return Array.from(new Uint8Array(digest))
    .map((b) => b.toString(16).padStart(2, "0"))
    .join("");
}

export function constantTimeEqual(a: string, b: string): boolean {
  const enc = new TextEncoder();
  const ab = enc.encode(a);
  const bb = enc.encode(b);
  if (ab.length !== bb.length) {
    return false;
  }
  let diff = 0;
  for (let i = 0; i < ab.length; i++) {
    diff |= ab[i] ^ bb[i];
  }
  return diff === 0;
}
