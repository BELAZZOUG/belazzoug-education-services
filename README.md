# Belazzoug Education & Services — MVP v1

Starter project for a multilingual services platform. This is a source-code scaffold, not a deployed website.

## Included
- Next.js App Router + TypeScript starter
- Arabic/French/English/Russian service catalogue
- Public service-request form (no customer account)
- Admin dashboard scaffold
- Supabase SQL schema with roles, requests, documents, status updates, courses, groups, enrollments, payments and audit logs
- Private storage bucket and row-level security policies

## Requirements
- Node.js 20+
- Supabase project
- npm

## Run locally
1. `npm install`
2. Copy `.env.example` to `.env.local` and fill in Supabase values.
3. Run the SQL in `supabase/schema.sql` in the Supabase SQL Editor.
4. `npm run dev`
5. Open http://localhost:3000

## Important setup
Create your first administrator in Supabase Authentication, then assign the `admin` role in `staff_profiles` using that user's UUID. Never expose the Supabase service-role key in the browser.

## Security notes
- Customer uploads belong in a private bucket; use signed URLs after authorization.
- The demo form intentionally does not upload identity documents yet. Add a server-side upload flow with file type/size checks and authenticated staff access before accepting passports or financial documents.
- Do not send document contents through WhatsApp or email. Send only request references and status notifications.
- Visa decisions are made by the relevant authorities. The platform provides administrative preparation/support only and does not guarantee outcomes.
- Configure email and WhatsApp messaging through approved providers after obtaining consent.

## Suggested next steps
1. Add server-side validation and rate limiting.
2. Add OTP-based request tracking.
3. Add staff authentication and role-protected routes.
4. Add private document upload and audit trail.
5. Configure transactional email and WhatsApp templates.
6. Build Expo mobile app against the same API.
