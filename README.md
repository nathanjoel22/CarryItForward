# Carry It Forward

A simple monthly household budget. Set an amount for each category, enter receipts and income, and see what's left. Closing a month carries leftover money forward.

The site is two files:

- `index.html` is the whole app.
- `config.js` holds the two settings that switch on accounts: a Supabase project address and its publishable key. With both left empty the app still works, and keeps each budget in the browser it was made in.

Never put a Supabase secret key in this repository. Everything here is public.
