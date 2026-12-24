# Shehensha P & Mujeeda Shahana P — Wedding Reception Invitation

This project is a separate copy of the Mubeen–Jabeera invitation website, retaining its original visual design, typography, animations, countdown, music controls, sound effects, RSVP interactions, guest wishes, and admin dashboard.

## Couple and event details
- Groom: Shehensha P
- Bride: Mujeeda Shahana P
- Reception: 16 January 2027, 10:00 AM
- Islamic date supplied by the family: 8 Sha'ban 1448 AH
- Groom's parents: Abdul Kareem & Sheharbanu
- Groom's address: Pilakkal House, Ambalakkadavu
- Bride's parents: Mujeeb Rahiman & Shahana
- Bride's address: Pattani House, Pallisseri
- Venue: use the Google Maps button in the invitation (the short link was supplied by the family)

The Gregorian date is set to 16 January 2027 to prioritize 8 Sha'ban 1448 AH, as selected in the conversation. Local moon-sighting may shift the observed date by one day, so confirm with the family before publishing.

## Project files
- `index.html` — invitation content and layout
- `style.css` — original visual design and responsive animations
- `script.js` — invitation configuration, countdown, music, sound, RSVP, wishes
- `assets/music/nikkah.mp3` — background music file
- `admin/` — RSVP and guest-wishes dashboard
- `supabase-setup.sql` — schema and policies used by the separate Supabase project

## Supabase
The public site is configured to use the separate Shehensha–Mujeeda Supabase project and these tables:
- `public.shehensha_guest_wishes`
- `public.shehensha_guest_rsvps`

The SQL setup was supplied and run in that new Supabase project. Do not use the service-role key in the website. The publishable key is used in the client-side app with Row Level Security enabled.

The existing admin dashboard includes an Edit action for RSVP records. Since the initial SQL was already run before this exact-source transfer, run `admin-update-policy.sql` once in the same Supabase SQL Editor to enable that optional edit action.

### Admin dashboard setup
1. In the new Supabase project, create the admin user under **Authentication → Users**.
2. In `admin/admin.js`, replace `REPLACE_WITH_YOUR_NEW_SUPABASE_ADMIN_EMAIL` with that exact user's email address.
3. Open `admin/admin.html` after deployment to sign in.

Only create trusted admin users in this new Supabase project. The admin page uses the project's Supabase Auth login.

## Local preview
Open `index.html` with VS Code Live Server or any static HTTP server. Music starts after the visitor opens the invitation because browsers require a user gesture for audio playback.

## Deploy
Commit and push this folder to a new GitHub repository, then connect that repository to a new Netlify site. Publish directory: `.`. No build command is required.
