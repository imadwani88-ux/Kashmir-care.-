# Kashmir Care — patient web app prototype

A mobile-first patient-facing web prototype for the Kashmir Care family healthcare subscription concept.

## Current status
- Frontend: React + Vite responsive web app / PWA shell.
- Uses illustrative dummy data in browser memory only.
- No authentication, payments, live bookings, lab integration, GPS or real medical records.
- Family additions and booking requests reset on refresh. This is intentional for this first UI prototype.
- Prices and test entries are illustrative placeholders, not commercial offers or clinical advice.

## Run locally
Requires Node.js 20+:
```bash
npm install
npm run dev
```
Open the local URL printed by Vite.

## Build
```bash
npm run build
```
The deployable static output is in `dist/`.

## Backend foundation
`supabase/migrations/0001_initial_schema.sql` contains an initial relational schema for profiles, roles, families, family members, plans, subscriptions, checkup entitlements, tests and bookings.

Do not apply this migration to an existing production database. Use a fresh development Supabase project first. The migration enables RLS but intentionally does not grant broad access to family or medical data. Add and test narrow policies before using real records.

## Next engineering milestones
1. Create a separate Supabase development project.
2. Apply the schema to that development project.
3. Add sign-up/login and profile creation.
4. Implement verified family membership and adult-member consent.
5. Implement server-side subscription activation and payment verification.
6. Implement transactional checkup booking so each member has four non-shareable annual entitlements.
7. Add lab assignment, pathologist review and secure report storage.
8. Conduct independent security, privacy and clinical workflow reviews.
9. Load-test and deploy production infrastructure.

## Safety and privacy
This is a prototype, not a production healthcare system. Use dummy data only. Never enter real patient details or upload real reports. No emergency service is provided by this demo. Emergency triage and ambulance dispatch must be designed with qualified local providers and must never be delayed by subscription/payment checks.
