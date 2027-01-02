-- Member-controlled Signal follows. No public follower list or extra profile data.
create table if not exists public.signal_follows (
  signal_id uuid not null references public.signals(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (signal_id, user_id)
);
alter table public.signal_follows enable row level security;
drop policy if exists "Members read own Signal follows" on public.signal_follows;
create policy "Members read own Signal follows" on public.signal_follows
  for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Members follow Signals" on public.signal_follows;
create policy "Members follow Signals" on public.signal_follows
  for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Members unfollow Signals" on public.signal_follows;
create policy "Members unfollow Signals" on public.signal_follows
  for delete to authenticated using (auth.uid() = user_id);
create index if not exists signal_follows_user_created_idx
  on public.signal_follows(user_id, created_at desc);
