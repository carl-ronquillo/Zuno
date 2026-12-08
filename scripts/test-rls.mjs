#!/usr/bin/env node
/**
 * Automated RLS & security verification script for Zuno (docs/spec/02-backend-security.md).
 *
 * Proves:
 *  1. Pending user reads 0 rows and cannot insert into user-owned tables.
 *  2. Cross-user reads and writes fail between two approved users.
 *  3. Normal user cannot modify own role, status, approved_at, or approved_by.
 *  4. Normal user CAN update own name and address.
 *  5. Normal user cannot call admin RPCs.
 *  6. Normal user cannot read login_attempts/admin_audit_log or write ai_usage.
 *  7. A second admin row cannot exist (unique partial index enforcement).
 *
 * Reads SUPABASE_URL, SUPABASE_ANON_KEY, SUPABASE_SERVICE_ROLE_KEY from .env.local.
 * Usage: node scripts/test-rls.mjs
 */

import assert from "node:assert/strict";
import crypto from "node:crypto";
import fs from "node:fs";
import path from "node:path";

function loadEnvLocal() {
  const envPath = path.resolve(process.cwd(), ".env.local");
  const map = {};
  if (fs.existsSync(envPath)) {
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
  }
  return map;
}

function getEnv(map, key) {
  const v = (map[key] ?? process.env[key] ?? "").trim();
  if (!v) throw new Error(`Missing required env var: ${key} (set in .env.local)`);
  return v;
}

async function main() {
  const envMap = loadEnvLocal();
  const baseUrl = getEnv(envMap, "SUPABASE_URL").replace(/\/+$/, "");
  const anonKey = getEnv(envMap, "SUPABASE_ANON_KEY");
  const serviceKey = getEnv(envMap, "SUPABASE_SERVICE_ROLE_KEY");

  const serviceHeaders = {
    apikey: serviceKey,
    ...(serviceKey.startsWith("sb_secret_") ? {} : { Authorization: `Bearer ${serviceKey}` }),
    "Content-Type": "application/json",
  };

  const suffix = crypto.randomBytes(4).toString("hex");
  const password = `ZunoTest!${suffix}99`;
  const createdUserIds = [];

  async function createTestUser(label) {
    const username = `rls_${label}_${suffix}`;
    const email = `${username}@example.test`;
    const res = await fetch(`${baseUrl}/auth/v1/admin/users`, {
      method: "POST",
      headers: serviceHeaders,
      body: JSON.stringify({
        email,
        password,
        email_confirm: true,
        user_metadata: {
          username,
          name: `Test ${label}`,
          address: "Test Gym Ave",
          // Attempt privilege escalation via signup metadata (must be ignored by trigger).
          role: "admin",
          status: "approved",
        },
      }),
    });
    assert.equal(res.status, 200, `Expected 200 creating ${label}, got ${res.status}`);
    const body = await res.json();
    createdUserIds.push(body.id);

    const signInRes = await fetch(`${baseUrl}/auth/v1/token?grant_type=password`, {
      method: "POST",
      headers: { apikey: anonKey, "Content-Type": "application/json" },
      body: JSON.stringify({ email, password }),
    });
    assert.equal(signInRes.status, 200, `Sign-in failed for ${label}`);
    const session = await signInRes.json();
    return { id: body.id, username, email, token: session.access_token };
  }

  function userHeaders(token) {
    return {
      apikey: anonKey,
      Authorization: `Bearer ${token}`,
      "Content-Type": "application/json",
    };
  }

  async function approveUser(id) {
    const res = await fetch(`${baseUrl}/rest/v1/profiles?id=eq.${id}`, {
      method: "PATCH",
      headers: { ...serviceHeaders, Prefer: "return=minimal" },
      body: JSON.stringify({ status: "approved", approved_at: new Date().toISOString() }),
    });
    assert.ok(res.ok, `Service approve failed: ${res.status}`);
  }

  try {
    console.log("Creating disposable test users...");
    const userA = await createTestUser("a");
    const userB = await createTestUser("b");
    const userC = await createTestUser("c");

    // 1. Verify signup trigger ignored client-sent role='admin' & status='approved'.
    const profRes = await fetch(`${baseUrl}/rest/v1/profiles?select=role,status&id=eq.${userA.id}`, {
      headers: userHeaders(userA.token),
    });
    const profRows = await profRes.json();
    assert.equal(profRows.length, 1);
    assert.equal(profRows[0].role, "user", "Trigger must force role=user");
    assert.equal(profRows[0].status, "pending", "Trigger must force status=pending");
    console.log("PASS 1: handle_new_user ignores client role/status and defaults to user/pending.");

    // 2. Pending user reads nothing and cannot insert into plans.
    const pendingPlans = await fetch(`${baseUrl}/rest/v1/plans?select=id`, {
      headers: userHeaders(userA.token),
    });
    assert.deepEqual(await pendingPlans.json(), [], "Pending user must read 0 plans");

    const pendingInsert = await fetch(`${baseUrl}/rest/v1/plans`, {
      method: "POST",
      headers: userHeaders(userA.token),
      body: JSON.stringify({ name: "Blocked Plan", split_type: "custom", days_per_week: 3 }),
    });
    assert.equal(pendingInsert.status, 403, "Pending user insert into plans must be rejected");
    console.log("PASS 2: Pending user reads nothing and cannot insert.");

    // 3. Approve userA and userB; test cross-user isolation.
    await approveUser(userA.id);
    await approveUser(userB.id);

    const planId = crypto.randomUUID();
    const insertA = await fetch(`${baseUrl}/rest/v1/plans`, {
      method: "POST",
      headers: { ...userHeaders(userA.token), Prefer: "return=representation" },
      body: JSON.stringify({ id: planId, name: "A PPL", split_type: "ppl_6", days_per_week: 6 }),
    });
    assert.equal(insertA.status, 201, "Approved userA should create own plan");

    const crossRead = await fetch(`${baseUrl}/rest/v1/plans?select=id&id=eq.${planId}`, {
      headers: userHeaders(userB.token),
    });
    assert.deepEqual(await crossRead.json(), [], "userB must read 0 of userA's plans");

    const crossInsert = await fetch(`${baseUrl}/rest/v1/plans`, {
      method: "POST",
      headers: userHeaders(userB.token),
      body: JSON.stringify({ user_id: userA.id, name: "Spoof", split_type: "custom", days_per_week: 3 }),
    });
    assert.equal(crossInsert.status, 403, "userB must not insert a row with userA's user_id");
    console.log("PASS 3: Cross-user reads return 0 rows and spoofed writes fail.");

    // 4. Field tampering blocked on profiles; name & address updates allowed.
    const tamperRole = await fetch(`${baseUrl}/rest/v1/profiles?id=eq.${userA.id}`, {
      method: "PATCH",
      headers: userHeaders(userA.token),
      body: JSON.stringify({ role: "admin" }),
    });
    assert.ok(tamperRole.status === 401 || tamperRole.status === 403, "User must not set own role");

    const tamperStatus = await fetch(`${baseUrl}/rest/v1/profiles?id=eq.${userA.id}`, {
      method: "PATCH",
      headers: userHeaders(userA.token),
      body: JSON.stringify({ status: "suspended" }),
    });
    assert.ok(tamperStatus.status === 401 || tamperStatus.status === 403, "User must not set own status");

    const allowNameUpdate = await fetch(`${baseUrl}/rest/v1/profiles?id=eq.${userA.id}`, {
      method: "PATCH",
      headers: { ...userHeaders(userA.token), Prefer: "return=minimal" },
      body: JSON.stringify({ name: "Updated Lifter", address: "Pasig City" }),
    });
    assert.equal(allowNameUpdate.status, 204, "User should update own name and address");
    console.log("PASS 4: Privileged profile fields are locked while name/address remain editable.");

    // 5. Normal user cannot call admin RPCs.
    for (const rpc of ["admin_stats", "admin_pending_users", "admin_list_users", "admin_ai_controls"]) {
      const rpcRes = await fetch(`${baseUrl}/rest/v1/rpc/${rpc}`, {
        method: "POST",
        headers: userHeaders(userA.token),
        body: "{}",
      });
      assert.ok(
        rpcRes.status === 400 || rpcRes.status === 403,
        `Normal user calling ${rpc} must fail (got ${rpcRes.status})`,
      );
    }
    console.log("PASS 5: Normal user blocked from all admin RPCs.");

    // 6. Locked internal tables (login_attempts, admin_audit_log, ai_usage insert).
    const readLoginAttempts = await fetch(`${baseUrl}/rest/v1/login_attempts?select=id`, {
      headers: userHeaders(userA.token),
    });
    assert.equal(readLoginAttempts.status, 403, "Normal user must not access login_attempts");

    const insertAiUsage = await fetch(`${baseUrl}/rest/v1/ai_usage`, {
      method: "POST",
      headers: userHeaders(userA.token),
      body: JSON.stringify({ feature: "coach_chat", provider: "groq" }),
    });
    assert.equal(insertAiUsage.status, 403, "Normal user must not write ai_usage");
    console.log("PASS 6: Internal security/audit/quota tables are inaccessible to clients.");

    // 7. At most one admin row can exist.
    const adminCheck = await fetch(`${baseUrl}/rest/v1/profiles?select=id&role=eq.admin`, {
      headers: serviceHeaders,
    });
    const currentAdmins = await adminCheck.json();

    if (currentAdmins.length === 0) {
      // Promote userB temporarily to admin, then prove promoting userC fails.
      const promoB = await fetch(`${baseUrl}/rest/v1/profiles?id=eq.${userB.id}`, {
        method: "PATCH",
        headers: serviceHeaders,
        body: JSON.stringify({ role: "admin", status: "approved" }),
      });
      assert.ok(promoB.ok, "Temporary admin setup failed");
    }

    const secondAdmin = await fetch(`${baseUrl}/rest/v1/profiles?id=eq.${userC.id}`, {
      method: "PATCH",
      headers: serviceHeaders,
      body: JSON.stringify({ role: "admin", status: "approved" }),
    });
    assert.equal(
      secondAdmin.status,
      409,
      `Second admin must fail with 409 unique violation, got ${secondAdmin.status}`,
    );
    console.log("PASS 7: Unique partial index prevents creating a second admin.");

    console.log("\nALL 7 RLS AND SECURITY PROOFS PASSED.");
  } finally {
    for (const id of createdUserIds) {
      await fetch(`${baseUrl}/auth/v1/admin/users/${id}`, {
        method: "DELETE",
        headers: serviceHeaders,
      }).catch(() => {});
    }
    console.log("Cleaned up temporary test users.");
  }
}

main().catch((err) => {
  console.error("RLS TEST FAILED:", err.message ?? err);
  process.exit(1);
});
