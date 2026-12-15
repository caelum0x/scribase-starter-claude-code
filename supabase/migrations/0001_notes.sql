-- The starter's first table. Row level security is on from the first
-- migration: each signed-in user sees and changes only their own notes, and
-- the public (anon) key reads nothing.
create table public.notes (
  id bigint generated always as identity primary key,
  owner_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  body text not null check (char_length(body) between 1 and 10000),
  created_at timestamptz not null default now()
);

create index notes_owner_created on public.notes (owner_id, created_at desc);

alter table public.notes enable row level security;

create policy "notes: owner reads" on public.notes
  for select to authenticated using (owner_id = (select auth.uid()));
create policy "notes: owner adds" on public.notes
  for insert to authenticated with check (owner_id = (select auth.uid()));
create policy "notes: owner edits" on public.notes
  for update to authenticated
  using (owner_id = (select auth.uid())) with check (owner_id = (select auth.uid()));
create policy "notes: owner deletes" on public.notes
  for delete to authenticated using (owner_id = (select auth.uid()));

revoke all on public.notes from anon;
grant select, insert, update, delete on public.notes to authenticated;
