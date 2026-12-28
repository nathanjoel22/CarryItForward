# Carry It Forward

A simple monthly household budget. Set an amount for each category, enter receipts and income, and see what's left. Closing a month carries leftover money forward.

The site: https://nathanjoel22.github.io/CarryItForward/

## What's here

- `index.html` is the whole app.
- `config.js` holds the two settings that switch on accounts: a Supabase project address and its publishable key. With both left empty the app still works, and keeps each budget in the browser it was made in.
- `supabase-setup.sql` creates the one database table that accounts use, and the rules that keep each person's rows to themselves. Run it once in the Supabase SQL Editor.
- `apple-touch-icon.png` is the icon a phone shows when the site is added to its home screen.
- The logo is drawn inside `index.html` as vector outlines, so there is no image file for it. Its lettering comes from the Besley typeface (SIL Open Font License).

## Accounts

With `config.js` filled in, the site opens on a sign-in page. People sign up with an email and a password, start from an empty budget, and their budget follows them to any device. Someone who has signed in on a device goes straight to their budget there until they sign out. "Forgot password?" emails a link that opens the site and asks for a new password. That email is sent by the Supabase project, which needs a mailbox to send from (Authentication > Emails > SMTP Settings).

Never put a Supabase secret key in this repository. Everything here is public.
- `scan/` holds the free on-device text reader (Tesseract.js, Apache License 2.0) used for receipt photos. Photos are read in the browser and are never uploaded or saved.
