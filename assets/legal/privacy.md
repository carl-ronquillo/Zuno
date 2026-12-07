# Zuno Privacy Policy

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
