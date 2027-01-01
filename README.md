# Sami Dukan

Credit ledger plus simple point of sale for a Kampala kiosk. Phone-first, works offline, backs up to the cloud.

## Setup (about 15 minutes)
1. Create a free project at supabase.com.
2. SQL Editor > paste `schema.sql` > Run.
3. Authentication > Providers > Email: turn **off** "Confirm email" (shopkeepers can log in straight away).
4. Click **Connect** at the top of the dashboard (or Settings > API Keys): copy the Project URL and the **publishable** key (starts with `sb_publishable_`). Never use the secret key.
5. Open `index.html`, paste them into `SB_URL` and `SB_KEY` near the top of the script.
6. Push all files in this folder to a GitHub repo, then Settings > Pages > deploy from `main` / root.
7. Open the Pages link on the shop phone, create the account, then "Add to Home screen".

The publishable key (formerly called the anon key) is meant to be public; the row-level security in `schema.sql` is what keeps each shop's data private.

## How it works
- Every change saves on the phone first, then uploads when there is signal.
- The service worker lets the app open with no signal after the first visit.
- Customers > Share list or Download CSV gives the shopkeeper his own copy of all debts.

## Known limits (v1)
- One phone per shop. Two phones editing the same shop will overwrite each other (last write wins).
- The whole shop is stored as one JSON record, fine for a year or two of one kiosk. Move to separate tables if a shop grows large.
- Email login only. Passwords can be reset from the Supabase dashboard.
- No stock tracking, receipts or reports yet, by design.
- Test on the real phone with airplane mode before handing it over.
