# Zuno agent rules

Read docs/spec/01-product.md, docs/spec/02-backend-security.md and docs/spec/03-design.md before any work. They are the source of truth. If a request conflicts with them, stop and ask.

## Working agreement
- Work in phases, one at a time. At the end of each phase: run flutter analyze and flutter test, list what is done and what is not, then stop and wait for approval.
- For anything bigger than one file, show a short plan first, then build.
- Never invent package versions. Add packages with flutter pub add so the resolver picks them. Never invent AI model IDs: read each provider's live model list and put the chosen IDs in environment variables.
- Small commits with conventional messages. Never commit secrets. Run gitleaks if it is installed.
- Never run destructive commands without asking: deleting folders outside build output, resetting or wiping the linked remote database, force pushes.
- No secrets in Dart code, assets, logs, or committed config. Only SUPABASE_URL and SUPABASE_ANON_KEY may ship in the app.
- Every table gets row level security in the same migration that creates it.
- All user-facing copy uses concrete gym language. No buzzwords, no em dashes, no emojis in headings.
- Follow docs/spec/03-design.md on every screen. No default Material look.
- If a product decision is unclear, ask one question and propose a default. Be quota-efficient: read only the files you need, never re-scan the whole repo, keep chat replies short, and prefer small targeted edits over rewrites.
- Dart style: null safety, no dynamic, feature-first folders, files under 300 lines. Unit tests for domain logic: progression, recovery, plateau, calorie math, unit conversion, rest timer.

## Folder layout
lib/core (theme, motion, widgets, env, utils)
lib/data (drift database, repositories, sync outbox)
lib/domain (pure Dart rules and calculators)
lib/features/auth, admin, onboarding, planner, workout, exercises, nutrition, coach, progress, calendar, settings, legal
supabase/migrations, supabase/functions, supabase/seed
scripts, docs/spec, test, assets (fonts, seed json, legal markdown)
