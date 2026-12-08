-- Seed active v1.0.0 Terms of Service and Privacy Policy
insert into public.legal_versions (doc_type, version, content_md, is_active)
values
  ('terms', '1.0.0', '# Zuno Terms and Conditions

**[DRAFT TEMPLATE - REQUIRES HUMAN LEGAL REVIEW BEFORE PUBLIC LAUNCH]**

Version: 1.0.0

## 1. Fitness and Nutrition Disclaimer
Zuno is a personal training log and nutrition estimation tool. All calorie targets, macro targets, US Navy body fat values, muscle recovery percentages, plateau flags, meal photo estimates, and AI coach replies are informational estimates only. Zuno does not provide medical advice, diagnosis, or treatment. Consult a qualified physician or registered dietitian before making major training or dietary changes, especially if you have an existing injury or medical condition.

## 2. Accounts and Admin Approval
Registration requires email verification and manual approval by the app administrator. You agree to provide accurate account details and keep your password secure. The administrator may reject registrations or suspend accounts that abuse AI limits or attempt unauthorized access.

## 3. Acceptable Use
You may not probe, bypass, or abuse authentication, rate limits, storage endpoints, or AI coach guardrails.

## 4. Account Deletion and Data Export
You can export your stored training and nutrition data as JSON or permanently delete your account and server data at any time from Settings.
', true),
  ('privacy', '1.0.0', '# Zuno Privacy Policy

**[DRAFT TEMPLATE - REQUIRES HUMAN LEGAL REVIEW BEFORE PUBLIC LAUNCH]**

Version: 1.0.0

## 1. Data Privacy Compliance
If you reside in the Philippines, your personal data is handled in consideration of the Data Privacy Act of 2012 (Republic Act No. 10173). Please have this draft reviewed by qualified legal counsel prior to public distribution.

## 2. Information We Collect
- Account details: name, username, email address, and address collected at registration.
- Training and nutrition logs: splits, workouts, sets, body metrics, weekly check-ins, meal logs, and coach chat history.
- Meal photos: optional photos uploaded solely for AI food item identification.

## 3. Third-Party AI Processing Notice
Food photos and AI coach chat prompts are transmitted to third-party open-weight AI API providers (such as OpenRouter, Groq, or Cloudflare Workers AI) to generate food item identifications and coaching replies. Your email address and physical address are never included in AI prompts. Free-tier third-party AI providers may review or retain prompts under their own terms; do not include sensitive personal information in chat messages or photos.

## 4. Storage, Encryption, and Retention
- On-device data is stored in an encrypted SQLCipher database whose key is stored in Android Keystore.
- Meal photos have EXIF metadata stripped on-device before upload to private storage and are automatically deleted after 7 days. Textual meal nutrition records remain until you delete them or delete your account.
- You may request a JSON export or permanently erase all server records directly from Settings -> Account.
', true)
on conflict (doc_type, version) do update set
  content_md = excluded.content_md,
  is_active = excluded.is_active;
