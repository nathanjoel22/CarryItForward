-- Carry It Forward: database for accounts
--
-- Run this once in your Supabase project:
--   SQL Editor > New query > paste everything in this file > Run
-- It is safe to run again; nothing already saved is touched.

-- One row per saved document. Each person has a "book" (their categories,
-- budgets and closed months) and one row for every month of receipts.
create table if not exists public.budget_docs (
  user_id    uuid        not null default auth.uid() references auth.users (id) on delete cascade,
  doc_id     text        not null,
  data       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, doc_id),
  -- only the documents the app writes: "book", or a month such as "m-2026-12"
  constraint budget_docs_doc_id_check
    check (doc_id = 'book' or doc_id ~ '^m-(19|20|21)[0-9]{2}-(0[1-9]|1[0-2])$'),
  -- a ceiling far above any real month, so nobody can use this table as free storage
  constraint budget_docs_size_check
    check (octet_length(data::text) <= 500000)
);

-- Row-level security: a signed-in person reaches only the rows that are theirs.
-- Someone who is not signed in reaches nothing at all.
alter table public.budget_docs enable row level security;

revoke all on table public.budget_docs from anon, authenticated;
grant select, insert, update, delete on table public.budget_docs to authenticated;

drop policy if exists "People read their own budget" on public.budget_docs;
create policy "People read their own budget"
  on public.budget_docs for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "People add to their own budget" on public.budget_docs;
create policy "People add to their own budget"
  on public.budget_docs for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "People change their own budget" on public.budget_docs;
create policy "People change their own budget"
  on public.budget_docs for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "People delete from their own budget" on public.budget_docs;
create policy "People delete from their own budget"
  on public.budget_docs for delete to authenticated
  using ((select auth.uid()) = user_id);


-- ---------------------------------------------------------------------------
-- Keep this for later: setting a password by hand.
--
-- People normally reset a forgotten password themselves, from the
-- "Forgot password?" link on the sign-in sheet. If the reset email can't
-- reach someone, you can set a temporary password for them here: put their
-- email and a temporary password in the two quoted places below, remove the
-- two dashes at the start of each of the three lines, and run just those
-- lines. Then tell them the temporary password; they can change it under
-- Set up once they are signed in.
--
-- update auth.users
--    set encrypted_password = extensions.crypt('temporary-password-here', extensions.gen_salt('bf'))
--  where email = 'friend@example.com';
-- ---------------------------------------------------------------------------
