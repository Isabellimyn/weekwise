-- Run in your existing Supabase project's SQL Editor.
-- Does not alter or delete existing time_blocks.
create table if not exists public.tracker_options (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  kind text not null check (kind in ('category','activity')),
  name text not null,
  color text,
  created_at timestamptz not null default now(),
  unique(user_id,kind,name)
);
create index if not exists tracker_options_user_idx on public.tracker_options(user_id);
alter table public.tracker_options enable row level security;
drop policy if exists "read own options" on public.tracker_options;
drop policy if exists "insert own options" on public.tracker_options;
drop policy if exists "delete own options" on public.tracker_options;
create policy "read own options" on public.tracker_options for select to authenticated using ((select auth.uid()) = user_id);
create policy "insert own options" on public.tracker_options for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "delete own options" on public.tracker_options for delete to authenticated using ((select auth.uid()) = user_id);
