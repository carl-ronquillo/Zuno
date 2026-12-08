#!/usr/bin/env node
/**
 * One-time admin seed script for Zuno (Step 10).
 * Reads credentials strictly from git-ignored .env.local.
 * Aborts if an admin account already exists in public.profiles.
 *
 * Usage: node scripts/seed-admin.mjs
 */

import fs from "node:fs";
import path from "node:path";

function loadEnvLocal() {
  const envPath = path.resolve(process.cwd(), ".env.local");
  if (!fs.existsSync(envPath)) {
    throw new Error(".env.local not found. Copy .env.example to .env.local first.");
  }
  const map = {};
  for (const rawLine of fs.readFileSync(envPath, "utf8").split(/\r?\n/)) {
    const line = rawLine.trim();
    if (!line || line.startsWith("#")) continue;
    const eq = line.indexOf("=");
    if (eq === -1) continue;
    const key = line.slice(0, eq).trim();
    let val = line.slice(eq + 1).trim();
    if ((val.startsWith('"') && val.endsWith('"')) || (val.startsWith("'") && val.endsWith("'"))) {
      val = val.slice(1, -1);
    }
    map[key] = val;
  }
  return map;
}

function requireVal(env, key) {
  const v = (env[key] ?? process.env[key] ?? "").trim();
  if (!v) throw new Error(`Missing required value in .env.local: ${key}`);
  return v;
}

async function main() {
  const env = loadEnvLocal();
  const supabaseUrl = requireVal(env, "SUPABASE_URL").replace(/\/+$/, "");
  const serviceKey = requireVal(env, "SUPABASE_SERVICE_ROLE_KEY");
  const username = requireVal(env, "ADMIN_USERNAME");
  const email = requireVal(env, "ADMIN_EMAIL");
  const password = requireVal(env, "ADMIN_PASSWORD");
  const name = (env.ADMIN_NAME ?? "Zuno Admin").trim() || "Zuno Admin";

  if (!supabaseUrl.startsWith("https://")) {
    throw new Error("SUPABASE_URL must use HTTPS.");
  }
  if (!/^[a-zA-Z0-9_]{3,30}$/.test(username)) {
    throw new Error("ADMIN_USERNAME must be 3 to 30 alphanumeric or underscore characters.");
  }
  if (password.length < 10) {
    throw new Error("ADMIN_PASSWORD must be at least 10 characters.");
  }

  const serviceHeaders = {
    apikey: serviceKey,
    ...(serviceKey.startsWith("sb_secret_") ? {} : { Authorization: `Bearer ${serviceKey}` }),
    "Content-Type": "application/json",
  };

  // 1. Abort if any admin already exists.
  const checkRes = await fetch(
    `${supabaseUrl}/rest/v1/profiles?select=id,username&role=eq.admin&limit=1`,
    { headers: serviceHeaders },
  );
  if (!checkRes.ok) {
    throw new Error(`Failed checking existing admin (HTTP ${checkRes.status}).`);
  }
  const existingAdmins = await checkRes.json();
  if (existingAdmins.length > 0) {
    console.error("Aborted: an admin profile already exists. Only one admin is permitted.");
    process.exit(1);
  }

  // 2. Create auth user with email pre-confirmed.
  // Trigger handle_new_user inserts the profile as role='user', status='pending'.
  const createRes = await fetch(`${supabaseUrl}/auth/v1/admin/users`, {
    method: "POST",
    headers: serviceHeaders,
    body: JSON.stringify({
      email,
      password,
      email_confirm: true,
      user_metadata: {
        username,
        name,
        address: "",
      },
    }),
  });

  if (!createRes.ok) {
    const errText = await createRes.text();
    throw new Error(`Failed creating admin auth user (HTTP ${createRes.status}): ${errText}`);
  }

  const created = await createRes.json();
  const adminId = created.id;
  if (!adminId) {
    throw new Error("Auth user creation succeeded without returning an id.");
  }

  // 3. Elevate to role='admin', status='approved' via service role.
  const patchRes = await fetch(
    `${supabaseUrl}/rest/v1/profiles?id=eq.${encodeURIComponent(adminId)}`,
    {
      method: "PATCH",
      headers: { ...serviceHeaders, Prefer: "return=minimal" },
      body: JSON.stringify({
        role: "admin",
        status: "approved",
        approved_at: new Date().toISOString(),
      }),
    },
  );

  if (!patchRes.ok) {
    const errText = await patchRes.text();
    throw new Error(`Failed elevating admin profile (HTTP ${patchRes.status}): ${errText}`);
  }

  console.log(`Admin account seeded successfully (id: ${adminId}, username: ${username}).`);
  console.log("IMPORTANT: Remove SUPABASE_SERVICE_ROLE_KEY and ADMIN_PASSWORD from .env.local now.");
}

main().catch((err) => {
  console.error(err.message ?? err);
  process.exit(1);
});
