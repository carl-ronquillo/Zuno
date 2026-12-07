# Zuno Release Hardening & Test Checklist

## 1. Pre-Launch Security Checklist (20-Item Evidence Audit)

| # | Control | Status | Evidence / File |
|---|---|---|---|
| 1 | Hide API keys | PASS | Only `SUPABASE_URL` and `SUPABASE_ANON_KEY` in `lib/core/env/app_env.dart`. Provider keys live in Supabase Function secrets only. |
| 2 | Purge git secrets | PASS | `.gitignore` blocks `.env*`, `env/*.json`, `key.properties`, `*.jks`, `*.keystore`, `build/symbols/`. CI runs `gitleaks` in `.github/workflows/ci.yml`. |
| 3 | Public DB key only in client | PASS | Verified via `AppEnv.fromDefines()` (`env/prod.example.json`). |
| 4 | RLS on every table, tested | PASS / RUN LIVE | All 24 tables enable RLS in the same SQL migration (`supabase/migrations/20261208000100..000400`). Run `node scripts/test-rls.mjs` after `db push`. |
| 5 | Encrypt sensitive data | PASS | TLS in transit; SQLCipher Drift DB (`lib/data/database/zuno_database.dart`) keyed via Android Keystore (`db_key_store.dart`); session tokens in `flutter_secure_storage`. |
| 6 | Server-side auth | PASS | `_shared/auth.ts` verifies JWT + approved status/role in every Edge Function; admin RPCs start with `is_admin()`. |
| 7 | Lock record access | PASS | Owner policies `user_id = auth.uid() AND is_approved()` with parent ownership `WITH CHECK`. |
| 8 | Block field tampering | PASS | `profiles` revokes general `UPDATE`, grants `UPDATE (name, address)` only, plus `trg_profiles_guard_privileged` trigger. |
| 9 | Secure session handling | PASS | `ZunoAuthStorage` (`auth_storage.dart`): Remember me ON -> `flutter_secure_storage`; OFF -> RAM only. `supabase/config.toml` sets 1h JWT + refresh rotation. |
| 10 | Hash passwords | PASS | Handled strictly by Supabase Auth; passwords never logged or persisted in Drift. |
| 11 | Rate limit login | PASS | `supabase/functions/login/index.ts` locks `username + ip_hash` in `login_attempts` for 15 minutes after 5 failures. |
| 12 | Bot protection (CAPTCHA) | MANUAL CONFIG | Enable Cloudflare Turnstile or hCaptcha in Supabase Auth Dashboard -> Bot & Abuse Protection before public launch. |
| 13 | Parameterize queries | PASS | Drift typed queries and Supabase RPC typed parameters only; zero interpolated SQL strings. |
| 14 | Validate all input | PASS | Client checks + Zod schemas in every Edge Function + Postgres `CHECK` constraints. |
| 15 | Escape user content | PASS | All user text, AI coach replies, and legal docs render strictly with Flutter `Text` widgets (no HTML/WebView). |
| 16 | Restrict file uploads | PASS | Private `food-photos` bucket (`5 MiB`, JPEG/WebP), on-device EXIF strip (`compressAndStripExif`), server magic-byte check, owner-folder RLS, 7-day `purge-photos` cron. |
| 17 | Trim API responses | PASS | Explicit column selects across all functions, repositories, and admin RPCs (never `select *` on sensitive tables). |
| 18 | Security headers & Android manifest | PASS | `allowBackup="false"`, `fullBackupContent="false"`, `data_extraction_rules.xml`, `OverlayService` `exported="false"`, restricted CORS + `X-Content-Type-Options: nosniff`. |
| 19 | Force HTTPS | PASS | `network_security_config.xml` (`cleartextTrafficPermitted="false"`) + `AppEnv.assertTransportSecurity()` rejects `http://`. |
| 20 | Scan dependencies | PASS | `.github/workflows/ci.yml` runs `osv-scanner`; `.github/dependabot.yml` checks `pub` and `github-actions` weekly. Re-run `flutter pub outdated` before release. |

## 2. Real-Phone Test Script (Step 12 + Phase 5 Overlay Verification)

1. Connect phone via USB debugging and run:
   ```powershell
   flutter run --dart-define-from-file=env/prod.json
   ```
2. **Launch & Brand:** Cold start -> verify native splash hands off cleanly into the 3.8s scoreboard boot, red dot blink/pulse, ZUNO wordmark + Uno wake-up, and Hero Z travel. Re-launch -> verify 2.6s sequence and tap-to-skip after 1.2s.
3. **Auth & Approval:** Register a test account -> enter 6-digit Brevo OTP -> confirm Waiting for Approval screen -> sign in as Admin on a second device or browser -> approve user -> verify approval email arrives -> sign in as user with Remember Me OFF (restart app, confirm login required), then ON (restart app, confirm session stays).
4. **Offline Workout Logging:** Enable Airplane Mode -> start Push A -> skip warm-up -> open exercises out of order -> log sets in kg, lbs, and plates -> verify inline tips, PR badge, and outbox queue indicator (`Q`) -> disable Airplane Mode -> confirm outbox flushes automatically.
5. **Floating Overlay Rest Timer (Phase 5):**
   - Log a working set -> rest timer starts at 180s.
   - Tap `ENABLE FLOATING OVERLAY TIMER` -> grant Display over other apps permission.
   - Press Home or open YouTube/Spotify -> verify compact draggable dot-matrix timer appears over the other app.
   - Drag overlay to a corner; adjust/wait until `00:00` -> confirm slow continuous blink (1.0 to 0.35 opacity, no sound unless vibration enabled).
   - Tap overlay -> confirm it returns cleanly to Zuno.
   - Trigger another rest timer, background the app, long press overlay -> confirm rest skips immediately.
   - Revoke overlay permission in Android settings -> background during rest -> confirm silent ongoing notification fallback appears.
   - Note for testers: set Zuno battery optimization to **Unrestricted** on aggressive OEM ROMs (Xiaomi/Samsung/Oppo).
6. **Nutrition, Photo Estimate & Coach:** Log Filipino dish with grams slider + plate visual -> scan barcode -> take meal photo -> verify Uno thinking states, editable grams, DB-matched calories, and low-confidence badge -> ask Coach Uno a training question and an off-topic question.
7. **Theme, Export & Delete:** Toggle Dark / Light / System in Settings -> export JSON data -> verify Terms and Privacy screens -> delete a disposable test account and confirm server rows + storage photos are erased.

## 3. Signing Key & Release APK Commands (Steps 14 & 15)

1. Generate the release keystore once and back it up offline + in a password manager:
   ```powershell
   keytool -genkey -v -keystore android/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias zuno
   ```
2. Create git-ignored `android/key.properties`:
   ```properties
   storePassword=YOUR_STORE_PASSWORD
   keyPassword=YOUR_KEY_PASSWORD
   keyAlias=zuno
   storeFile=upload-keystore.jks
   ```
3. Build release split APKs with R8 minify and Dart obfuscation:
   ```powershell
   flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols --dart-define-from-file=env/prod.json
   ```
   Output APKs appear in `build/app/outputs/flutter-apk/` (`app-arm64-v8a-release.apk` for modern Android phones). Keep `build/symbols/` for crash symbolication.
