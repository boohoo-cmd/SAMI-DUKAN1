-- Run once in Supabase: SQL Editor > New query > paste > Run
create table if not exists shops (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table shops enable row level security;
create policy "own row select" on shops for select using (auth.uid() = user_id);
create policy "own row insert" on shops for insert with check (auth.uid() = user_id);
create policy "own row update" on shops for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
