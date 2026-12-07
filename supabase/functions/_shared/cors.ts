// Restricted CORS headers for Zuno Edge Functions.
// Native mobile requests omit Origin; browser origins must match ALLOWED_ORIGINS.

const DEFAULT_HEADERS: Record<string, string> = {
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "X-Content-Type-Options": "nosniff",
  "Cache-Control": "no-store",
};

export function corsHeadersFor(req: Request): Record<string, string> {
  const origin = req.headers.get("origin");
  if (!origin) {
    return { ...DEFAULT_HEADERS };
  }

  const allowed = (Deno.env.get("ALLOWED_ORIGINS") ?? "")
    .split(",")
    .map((s) => s.trim())
    .filter((s) => s.length > 0);

  if (allowed.includes(origin)) {
    return {
      ...DEFAULT_HEADERS,
      "Access-Control-Allow-Origin": origin,
      Vary: "Origin",
    };
  }

  return { ...DEFAULT_HEADERS };
}

export function handlePreflight(req: Request): Response | null {
  if (req.method !== "OPTIONS") {
    return null;
  }
  const origin = req.headers.get("origin");
  const headers = corsHeadersFor(req);
  if (origin && !headers["Access-Control-Allow-Origin"]) {
    return new Response(null, { status: 403, headers });
  }
  return new Response(null, { status: 204, headers });
}
