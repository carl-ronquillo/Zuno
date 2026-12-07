# 02 Backend and security spec

The app is untrusted. Every rule is enforced in the database or in Edge Functions, never only in the Flutter client. The only values that ship in the app are SUPABASE_URL and SUPABASE_ANON_KEY.

## Core tables (schema public, RLS enabled on all)
profiles: id (equals auth.users.id), username (citext, unique), name, email, address, role (user or admin, default user), status (pending, approved, rejected, suspended, default pending), reject_reason, terms_version, terms_accepted_at, created_at, approved_at, approved_by.
- A unique partial index allows at most one row with role admin.
- A trigger on auth.users insert (handle_new_user) reads name, username, address from signup metadata, validates them, and ALWAYS writes role user and status pending. It ignores any role or status sent by a client.
- Users can update only name and address. Revoke update on profiles from anon and authenticated, then grant update only on those columns. A trigger also blocks changes to role, status, approved_at, approved_by unless the caller is the service role.

Other tables: user_settings, body_metrics, exercises (read for approved users, write for admin only), plans, plan_days, plan_exercises, workout_sessions, session_exercises, sets, weekly_checkins, foods (shared cache), custom_foods, meal_logs, meal_items, food_photos (with expires_at), chat_threads, chat_messages, ai_usage, login_attempts, admin_audit_log, legal_versions, legal_acceptances.
Every user-owned table has: id (uuid generated on the client), user_id (default auth.uid()), created_at, updated_at, deleted_at.

## Row level security
- Helper functions is_approved() and is_admin(): security definer, stable, with a fixed search_path.
- User-owned tables: select, insert, update, delete only where user_id = auth.uid() AND is_approved(). Insert and update use WITH CHECK so a user cannot write a row for someone else.
- Admin never reads private tables directly. Admin gets aggregates and actions through security definer RPCs that start with an is_admin() check: admin_stats, admin_pending_users, admin_list_users, admin_set_user_status (writes admin_audit_log), admin_ai_controls.
- Write an automated test (supabase/tests or a Node script with two test users and one admin) proving: cross-user reads fail, a pending user reads nothing, a user cannot set their own role or status, a user cannot call admin RPCs, and a second admin row cannot exist.

## Auth flows
- Register: signUp with metadata (name, username, address). The Confirm signup email template shows the 6 digit code with the Token placeholder. The app calls verifyOtp (type signup). The profile stays pending, and RLS blocks all data until approved. Record Terms acceptance through an RPC.
- Login: Edge Function login takes username and password, looks up the email with the service role, calls signInWithPassword, checks profile.status, and returns the session or one generic error. Record attempts in login_attempts and lock a username plus IP pair for 15 minutes after 5 failures. Admin uses the same function. The client routes by role.
- Remember me: ON keeps the session in flutter_secure_storage. OFF keeps it in memory only, so a restart requires login. Implement through a custom Supabase auth storage.
- Forgot password: resetPasswordForEmail, then verifyOtp (type recovery), then updateUser with the new password. The response always says: If that account exists, we sent a code.
- JWT expiry 1 hour with refresh token rotation. Sign out other sessions on password change.
- Password rule: at least 8 characters (suggest 10), reject a bundled list of very common passwords, show a strength meter.
- Rejected users see the reason. Suspended users see a clear message and cannot sync.
- Admin seed: scripts/seed-admin.mjs reads ADMIN_USERNAME, ADMIN_EMAIL, ADMIN_PASSWORD, SUPABASE_SERVICE_ROLE_KEY from .env.local. It creates the user with the email confirmed, sets role admin and status approved through the service role, and aborts if an admin already exists. No admin password in code, SQL, migrations, logs, docs, or the app.

## Edge Functions (Deno, TypeScript)
login, estimate-food, coach-chat, usda-proxy, purge-photos, notify-decision, delete-account, export-data.
Rules for all: verify the JWT and approved status (except login), validate the body with zod, restrict CORS, enforce per-user limits through ai_usage (5 photos per day, 30 chat messages per day, configurable by admin), set request timeouts, never log request bodies, return generic errors, keep keys in function secrets.
- estimate-food: input is a storage path. Download server-side, accept JPEG or WebP up to 5 MB, send to the vision provider, require JSON that matches the schema (retry once if it does not), then try providers in order: OpenRouter free vision model, Groq vision model, Cloudflare Workers AI. Provider order and model IDs come from environment variables. Return items only. Calories are computed in the app from matched database foods.
- coach-chat: server-side system prompt, context built server-side from the caller's own rows, full history stored in chat_messages, only the last N turns sent to the model. Refuse non-fitness topics, medical diagnosis, and extreme dieting.
- usda-proxy: search and fetch from FoodData Central, normalize to per-100g, upsert into foods, respect the 1,000 requests per hour limit.
- purge-photos: scheduled daily by pg_cron through pg_net. Delete objects older than 7 days through the Storage API, then delete or mark the food_photos rows.
- notify-decision: send the approval or rejection email through the Brevo API.

## Storage
Private bucket food-photos. Path is user_id/uuid.jpg. Storage policies allow owners to read and write only their own folder. Allowed types JPEG and WebP, max 5 MB. EXIF is stripped on the device before upload.

## On-device security
Drift database encrypted with SQLCipher. The key is generated on first launch and stored in flutter_secure_storage (Android Keystore). Tokens live only in secure storage. AndroidManifest: allowBackup false, cleartext traffic off through a network security config. Build with R8 minify and Dart obfuscation. Never log personal data.

## Pre-launch security checklist (mapped from the 20-item reference)
1. Hide API keys: no secret in the app, repo, or assets. Provider keys live in Supabase function secrets. The anon key is public by design and is protected by RLS.
2. Purge git secrets: .gitignore rules, gitleaks pre-commit hook and CI job. If a secret is ever committed, rotate it, do not just delete it.
3. Public database key only in the client: anon key only, never service_role.
4. Row level security on every table, tested.
5. Encrypt sensitive data: TLS in transit, SQLCipher on device, secure storage for tokens.
6. Server-side auth: every Edge Function and admin RPC verifies identity and role on the server.
7. Lock record access: owner-only policies with user_id = auth.uid().
8. Block field tampering: column grants plus triggers on role, status, user_id, and approval fields.
9. Secure session handling: secure storage, short JWT lifetime, refresh rotation, Remember me behaves as specified.
10. Hash passwords: Supabase Auth only. Never store or log passwords.
11. Rate limit login: login_attempts lockout plus Supabase auth rate limits.
12. Bot protection: Cloudflare Turnstile or hCaptcha on register and forgot password through Supabase CAPTCHA support (hardening phase, needs a WebView widget).
13. Parameterize queries: Supabase client and Drift bound parameters only. No string-built SQL. RPCs take typed parameters.
14. Validate all input: client form validation plus zod in functions plus CHECK constraints in the database.
15. Escape user content: render text with Flutter Text widgets only. If any WebView or HTML is ever used, sanitize first. Render AI output as plain text or limited markdown.
16. Restrict file uploads: type and size checks, private bucket, EXIF stripped, signed access only.
17. Trim API responses: select explicit columns, never select star on tables with sensitive columns, use views where useful.
18. Security headers and transport config: restrict CORS on functions, android:allowBackup false, no exported components that are not needed.
19. Force HTTPS: network security config blocks cleartext. Reject non-HTTPS endpoints in code.
20. Scan dependencies: flutter pub outdated, osv-scanner in CI, Dependabot, and a note to rerun before every release.
