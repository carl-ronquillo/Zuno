# 01 Product spec: Zuno

Zuno is an offline-first Android workout planner and nutrition tracker for experienced lifters. Voice: direct, gym language, no hype. The user knows what a pec deck is. Never explain basics.

## Roles
- User: registers, waits for admin approval, then uses the app.
- Admin: exactly one account, created only by a seed script. No admin registration anywhere. After admin login show only the admin area, nothing from the user app.

## Onboarding survey (first approved login)
Ask only what the system uses: preferred name, age or birth year, sex (for calorie formulas), height, weight, training experience in years, goal (build muscle, lose fat, maintain, strength), training days per week and which weekdays, session length, equipment access (full gym, limited, home), injuries or exercises to avoid, units (kg, lbs, or plates), default rest time, activity level outside the gym, optional diet preference. Show progress, allow back, save as you go.

## Splits and planner
- Templates: Push/Pull/Legs (3 and 6 day), Upper/Lower (4 day), Anterior/Posterior (4 day), Full Body (3 day), Bro split (5 day), PHUL (4 day), and Custom.
- The user picks a template and edits it (rename days, reorder, add, remove, swap exercises, change sets, reps, rest) or builds a custom split from scratch.
- Availability aware: from days per week and chosen weekdays, rank splits by fit (3 days: Full Body or one PPL cycle; 4: Upper/Lower or Anterior/Posterior; 5: Bro or Upper/Lower plus PPL; 6: PPL twice). Handle a missed day by offering shift, skip, or merge.
- Default PPL push day: Pec Deck, Incline Dumbbell Press, Lateral Raise Machine, Machine Shoulder Press, Tricep Pushdown, Tricep Extension. The user can add an extra exercise to a muscle (for example a lower chest movement) or swap a movement for an equivalent (machine press to dumbbell press).
- Defaults per exercise: 3 sets, 8 to 12 reps, 180 seconds rest. All editable.
- Time-limited mode: the user enters minutes available. Keep compounds first, trim accessory sets, superset isolation work, show estimated duration (about 2.5 minutes per set including rest).
- Exercise library: about 150 curated exercises. Fields: name, primary muscle, secondary muscles, equipment, compound or isolation, default rep range, load increment, cues, common mistakes, most-known flag, best-pick flag, evidence note, traditional note, swap alternatives.
- Muscle browser: pick a muscle (for example biceps) and see Most known, Best picks, and All, filterable by equipment, with a body map highlight. Mix evidence-based and traditional advice. Do not preach either side.

## Workout session (the core)
1. Start: choose today's planned workout or any other. Warm-up screen with short generic tips by session type (upper, lower, or both). Skippable in one tap.
2. The session screen is an unordered checklist. The user can open any exercise in any order (machine taken, do shoulders first). Each exercise has a state: not started, in progress, done, skipped. It becomes done when every planned set is logged or when the user taps Mark done. Done items sink to the bottom but stay editable. No forced back navigation. Do later and Swap equipment are one tap. A progress bar shows exercises done.
3. Exercise screen: dot-matrix body map of the targeted muscle with cues, last session numbers, set rows (weight, reps, optional RIR and a form-broke flag), add or remove sets, edit any set. Leave a slot per exercise for a future animation (Rive or Lottie).
4. Weight entry in kg, lbs, or plates (the user defines what one plate equals, globally or per exercise). Store kilograms internally and convert for display.
5. Tapping Set done saves the set and starts the rest timer (default 180 seconds, editable globally and per exercise). The timer can be skipped and adjusted by 30 seconds.
6. One-line dismissible tips after each set, rule based, from both evidence and gym tradition. Too light (reps above the range with clean form): add weight. Reps below the range or form broke down: lower the weight. Tips never block the flow.
7. Finish: summary (volume, PRs, duration), then an optional treadmill card ("More time? 10 to 15 minutes incline walk, about N kcal"), estimated as MET times body weight times hours, with dismiss and a stop-asking option.

## Floating rest timer (Android overlay)
- When the app goes to background during rest, show a small draggable overlay with only the countdown in dot-matrix digits.
- Tap returns to Zuno at the current exercise. Long press skips the rest.
- At zero the overlay blinks slowly and continuously (opacity about 1.0 to 0.35 over 1.6 seconds) until tapped. No sound by default. Vibration is an optional setting.
- Store the end timestamp, never count ticks. Survive the app being killed with a foreground service. Explain the permission on a clear screen before asking. If denied, fall back to an ongoing notification countdown.

## Progression, tips, and recovery (rules first, AI second)
- Double progression: when every working set reaches the top of the rep range for 2 sessions in a row with good form, suggest the next load (machine or cable: one plate or 2.5 to 5 kg; dumbbell: 2 kg; barbell: 2.5 kg) and reset the target to the bottom of the range. Example: 40 kg with more than 10 reps becomes 45 kg, aim for 8 clean reps. Surface it as a Weight has gone light card, driven by data rather than a fixed calendar.
- Plateau detection: estimated 1RM (Epley) flat or falling across 3 or more sessions. Offer: deload, change rep range, swap variation, check recovery and calories.
- Recovery estimate per muscle from hard sets and time since last session, with muscle-specific windows (24 to 72 hours) scaled by volume. Show as heat on the body map and as a list. Label it an estimate.
- Smart recommendations: suggest exercises by equipment, goal, and under-trained muscles. Default weekly target 10 to 20 hard sets per muscle for experienced lifters, adjustable.
- AI workout generator (optional button): produce or adjust a plan through the coach function. Validate the output against the exercise library schema before saving.

## Calendar
Custom month view. Completed: solid red dot. Planned: hollow dot. Rest: dash. Missed: crossed dot. PR day: small dot cluster. Tap a day for the workout, notes, and nutrition summary. A week strip on Home.

## Progress and analytics (user)
Strength per lift (e1RM line and PR list), weekly volume per muscle, push to pull balance, consistency heatmap, body weight with a 7-day moving average, measurements, nutrition adherence, check-in history. Computed from local data so it works offline. Dot-matrix chart style (dotted gridlines, dot markers). Every chart has an empty state that tells the user what to log.

## Weekly check-in
Once a week ask: body weight, waist, optional measurements, sleep, energy, soreness, stress, plan adherence, average calories. Rule-based tips with numbers from code. Target rates: muscle gain 0.25 to 0.5 percent of body weight per week, fat loss 0.5 to 1 percent per week. Tips are specific, for example: Body weight flat for 3 weeks while cutting. Cut 150 kcal or add a 15 minute walk on rest days. Keep up the good work when on track. Flag when intensity looks too low despite good adherence, or when calories run above target. The LLM may polish wording but never invents numbers.

## Nutrition (top notch)
- Calorie calculator: Mifflin-St Jeor BMR times activity factor gives TDEE, then a goal adjustment. Protein 1.6 to 2.2 g per kg, fat at least 0.6 g per kg (default 0.8), carbs fill the remainder. Targets editable. Show the formula inputs.
- Food search: local cache first, then USDA FoodData Central through the Edge Function proxy (cache every result), barcode scan via Open Food Facts, custom foods and recipes, and a seeded table of common Filipino dishes. Serving sizes in grams plus household measures. Cooking methods are separate entries (grilled, fried, boiled).
- Logging: breakfast, lunch, dinner, snacks, quick add, copy yesterday, favorites, recents.
- Visuals: calorie ring, macro bars, per-meal breakdown, fiber and sodium highlights, a plate view in dot-matrix proportions that scales with the grams slider, and weekly intake against target.
- Photo estimate: take or pick a photo, compress and strip EXIF on device, upload to private storage, Edge Function asks a vision model for JSON items with name, cooking_method, estimated_grams, confidence. Each item is matched to a database food and calories are computed in code, never taken from the model. The user edits grams or swaps matches, then confirms. Mark it clearly as an estimate and highlight low-confidence items. Cap of 5 photos per user per day. Photos are deleted after 7 days. Meal records stay forever.
- Body composition: weight trend, circumferences, US Navy body fat estimate (neck, waist, hip), manual body fat entry, lean mass estimate, trend charts. Label estimates.

## AI coach chat
Fitness and nutrition only. Full text history kept forever. FAQ chips (for example Why did my bench stall, How much protein, Fix my split, Do I need a deload). Context sent to the model: profile summary, current split, last 4 weeks of key lifts, targets. Never send the address or email. Safeguards: server-side system prompt, off-topic redirect, no medical diagnosis, safe replies around extreme dieting and eating disorders with a suggestion to see a professional, prompt-injection resistance, 4,000 character input cap, 30 messages per user per day, output rendered as plain text or markdown without HTML. The mascot is the coach avatar.

## Offline
Drift is the source of truth. Workouts, sets, body metrics, plans, cached foods, and timers work with no internet. Changes queue in an outbox and sync when online. Last write wins by updated_at, deletes are soft. Show a quiet sync indicator. Photo estimate, chat, uncached food search, registration, and login need internet and say so plainly.

## Auth screens
Login: username, password, Remember me. Register: name, username, email, address, password, accept Terms and Privacy (store version and timestamp), then email OTP, then a Waiting for approval screen, then onboarding after approval. Forgot password: email, OTP, new password. Rejected and suspended accounts see a clear message. Login errors are generic and never reveal whether a username exists.

## Admin area (admin only)
Dashboard: users by status, signups per day, DAU, WAU, MAU, workouts logged per day, meals logged, AI calls and failures per provider, storage used. Approvals queue with approve or reject plus reason, bulk actions, and an email on decision. Users list: search, suspend, unsuspend, delete user data. AI controls: daily caps, provider order, kill switch. Exercise library manager. Legal text versions. Audit log of every admin action. Admin sees aggregates, not users' private workout contents.

## Legal and trust
Terms and Conditions, Privacy Policy, health and nutrition disclaimer, AI processing notice, consent at register, account deletion in settings (removes all server data), JSON data export. Draft texts as markdown assets and flag them for human legal review.

## Out of scope for v1
iOS, wearables, social features, payments, FCM push, realistic 3D lift videos. Leave extension points.
