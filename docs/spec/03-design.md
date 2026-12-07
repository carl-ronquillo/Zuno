# 03 Design spec

## Identity
Zuno comes from uno: one more rep. The theme is dot matrix, like a gym scoreboard or a thermal printer. Racing red is rare and meaningful: the main action, the active state, a PR, a timer alert. Aim for 5 to 10 percent of any screen. The reference brand board gives colors and mood only. Do not copy any logo from it.

## Color tokens
Brand: Obsidian Black 111217, Ice Grey DFE5EB, Racing Red EF233C.
Dark (default): background 111217, surface-1 181A21, surface-2 1F222B, line 2B2F3A, text DFE5EB, text-secondary 9AA3B2, accent EF233C, accent-pressed C81C32.
Light: background DFE5EB, surface-1 EDF0F4, surface-2 F7F8FA, line C2CAD4, text 111217, text-secondary 4A5262, accent EF233C.
Functional, used sparingly: caution F2B84B (tips only), positive delta 4FD1A1 (PRs and good trends only).
Rules: run an automated contrast check on every token pair. Body text must reach 4.5:1 and large text and UI parts 3:1. Racing red on Ice Grey is below 4.5:1 for small text, so on light surfaces use red only for fills, icons, and large text. For small red text use C41A30. Button labels on red are bold, 16sp or larger.
Theme modes: Dark (default), Light, System. Persist the choice.

## Typography
Bundle every font as an asset (offline, open license). Do not fetch fonts at runtime.
- Display and numerals: Doto (dot-matrix). Use only for the timer, weights and reps, hero numbers, and the wordmark. If Doto is unavailable, use DotGothic16.
- Headings: Barlow Condensed, semibold or bold.
- Body and UI: IBM Plex Sans. Data labels and axis ticks: IBM Plex Mono.
Scale in sp: 12, 14, 16, 20, 24, 32, 48. Never use Inter, Space Grotesk, Instrument Serif, or serif italics.

## Dot-matrix language
- One reusable DotMatrix painter with a 8dp pitch and dot sizes 2, 3, 4dp. Everything below uses it.
- Used for: timer digits, logo, mascot face, chart gridlines and markers, the body map (muscles as dot clusters, intensity equals dot size or fill), calendar markers, progress bars (a row of dots that fills), loading indicator, empty states, splash.
- Content areas stay clean. A faint dot grid (6 percent opacity or less) is allowed only behind hero and empty states.

## Layout and shape
Spacing tokens only: 4, 8, 12, 16, 24, 32, 48, exposed as constants. No raw numbers in widgets. Radii: 4 (inputs, chips), 8 (cards), 16 (sheets). Hairline 1dp borders. Depth comes from surface tone, not shadows. Minimum tap target 48dp. Put primary actions in the bottom 40 percent of the screen.
User navigation: Today, Plan, Food, Progress, Coach. Settings from the profile button. Admin has its own shell: Dashboard, Approvals, Users, Controls.

## Components
Build custom: buttons (primary red fill, secondary outline, text), inputs, chips, set row, exercise tile, bottom bar, bottom sheet, dialogs, charts, calendar. Override the Material theme completely so no default blue, ripple, or stock card look remains.
Icons: a custom 7 by 7 dot-matrix set for navigation and key actions (home, plan, food, progress, coach, timer, check, plus, swap). Anything else may use one single outline icon package, used with restraint.

## Motion (top notch, not too much)
Durations: instant 90ms, fast 150ms, base 240ms, slow 400ms. Curves: easeOutCubic in, easeInCubic out, one spring for sheets. At most one hero motion per screen.
- Page change: fade plus 8dp slide, 240ms.
- Exercise tile to detail: shared element on the body map.
- Set done: the check dot fills, the row pulses to 1.03 scale for 150ms, light haptic.
- Weight and rep digits roll in dot-matrix style, 150ms.
- Rest timer: a ring of dots depletes, with a gentle pulse in the last 10 seconds.
- PR: one 600ms dot burst and a haptic.
- Rings and bars animate on first appearance only. Lists stagger at most 6 items, 30ms apart, first load only.
- Mascot: idle blink every 4 to 7 seconds, squint while lifting, spark on a PR, thinking dots in chat.
- Overlay timer blink as in the product spec.
- Respect the system reduce motion setting. Hold 60 fps: no blur, minimal saveLayer, RepaintBoundary around dot painters, precomputed dot grids.
- Never: scroll-triggered fades on every section, parallax, decorative loops.

## Launch sequence (hero animation)
Goal: a smooth opening that runs a little longer than usual to build anticipation, without ever blocking the app.
- Native splash: Android 12 and newer limit the system splash to a static icon, so the native splash (flutter_native_splash) shows only the static Z on the Obsidian background (Ice Grey in light mode). The first frame of the Flutter sequence must be pixel-identical to it so the handoff is invisible.
- Flutter sequence, first launch after install, about 3.8 seconds total:
  0.00 to 0.40s: Obsidian screen with a faint dot grid fading in (6 percent opacity).
  0.40 to 1.60s: scoreboard boot. A scan line sweeps down the grid and dots light row by row, scattering in and settling into the 5 by 7 Z.
  1.60 to 2.30s: the last dot, Racing Red, blinks twice, then one soft pulse (one more rep). Light haptic tick on the pulse.
  2.30 to 3.10s: the ZUNO wordmark builds with dot-matrix digit roll, then the line ONE MORE REP fades in beneath it in IBM Plex Mono.
  3.10 to 3.80s: the Z shrinks and travels to its place in the next screen as a shared element (Hero, 500ms, easeInOutCubic) while the rest cross-fades out. In Phase 9 the mascot Uno wakes beside the wordmark, eyes opening, before this move.
- Later launches run a shorter 2.6 second version of the same sequence. The user can tap to skip after 1.2 seconds. It is not a decorative loop. It plays once per launch.
- Real startup work (open the encrypted database, read secure storage, check the session, decide the route) runs in parallel from the first frame. The sequence has a minimum duration and never ends early. If startup takes longer than the sequence, the red dot keeps a gentle pulse until ready. Never delay beyond the minimum when startup is done.
- Reduce motion setting on: skip the scan and travel, show the finished logo with a 300ms fade, then continue.
- Light mode uses Ice Grey background with Obsidian dots and the same Red dot.

## Loading states
- Dot scanner: a row of 5 dots lighting in sequence, with the red dot leading, 1.2 second loop. Use it for any wait. Show it only after 300ms of waiting and keep it visible at least 400ms, so quick loads never flicker.
- Lists and cards use dot-grid skeletons, not gray bars. No shimmer sweep.
- Uploads and syncs with known progress use the dot progress row filling left to right.
- Photo estimate: Uno in the thinking expression with rotating plain status lines: Reading the plate, Matching foods, Counting calories.
- Loading never blocks navigation or offline logging.
- Smoothness rules: one AnimationController per sequence, precomputed dot positions, RepaintBoundary around the painter, no blur. Profile on a mid-range phone with flutter run --profile and fix any frame over 16ms. Test with debug frame timings before calling it done.

## Logo and mascot
Logo: a 5 by 7 dot-matrix Z in Ice Grey or Obsidian with the final dot in Racing Red (one more rep). Wordmark ZUNO in Doto. Produce SVG by script. Variants: adaptive app icon (foreground Z on an Obsidian background, plus a monochrome layer for themed icons), splash, light and dark lockups. It must stay legible at 48px.
Mascot Uno: a rounded-square LED face made from a dot grid, two dot eyes, a short mouth line, one red dot indicator on top. Expressions as dot patterns: idle, blink, focus, happy (PR), thinking, sleepy (rest day), sorry (error). Drawn in code with the DotMatrix painter. Used as the coach avatar, in empty states, onboarding, and splash. Once per screen at most, never over content.

## Banned list: what makes an app look generated, and what to do instead
1. Purple-to-blue gradient: use flat Obsidian, Ice Grey, Red. No gradients on surfaces.
2. Gradient hero text: solid text.
3. Emojis in headings: none.
4. Inter everywhere: use the fonts above.
5. Colored left-border cards: full hairline border or a tonal surface.
6. Glassmorphism cards: opaque tonal surfaces.
7. Low-contrast dark mode: tokens above with AA contrast.
8. Three icon boxes in a row: use data-led rows and varied layouts.
9. A badge above the headline: none.
10. One icon set used everywhere: custom dot icons plus restraint.
11. Untouched component library: fully themed custom components.
12. Sections fading in on scroll: no scroll reveals. Motion marks a state change only.
13. Cursor beam: not applicable on mobile.
14. Hover-fade buttons: pressed state is a tone shift plus 0.98 scale over 90ms.
15. Inconsistent spacing: spacing tokens only.
16. Em dashes: none in copy.
17. Generic buzzword copy: write like a training log. Example: 3 x 8 to 12. Last time 40 kg x 11. Add weight.
18. Serif italics for accent words: none.
19. Space Grotesk plus Instrument Serif pairing: none.
20. Grain over a gradient: none.

## Screens to build
Splash, Login, Register, OTP, Waiting for approval, Forgot password (2 steps), Onboarding (stepper), Today, Plan (split picker, day editor, exercise picker), Muscle browser, Exercise detail, Session checklist, Exercise logging, Session summary, Calendar, Progress (strength, volume, body, nutrition), Weekly check-in, Nutrition (diary, search, food detail, photo estimate, barcode, targets, body composition), Coach chat, Settings (units, timer, theme, legal, account, export, delete), Admin (dashboard, approvals, users, controls, audit log).
