-- The Common Signal: minimal discussion prototype schema
-- Apply after 0001_profiles.sql in a PRIVATE test project only.
-- RLS is enabled on every member-content table. No public registration is enabled here.

create table if not exists public.signals (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique check (slug ~ '^[a-z0-9-]{3,48}$'),
  name text not null check (char_length(name) between 2 and 80),
  description text not null default '' check (char_length(description) <= 500),
  created_by uuid not null references auth.users(id),
  created_at timestamptz not null default now()
);

create table if not exists public.posts (
  id uuid primary key default gen_random_uuid(),
  signal_id uuid not null references public.signals(id) on delete cascade,
  author_id uuid not null references auth.users(id) on delete cascade,
  title text not null check (char_length(title) between 1 and 160),
  body text not null check (char_length(body) between 1 and 10000),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.comments (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts(id) on delete cascade,
  author_id uuid not null references auth.users(id) on delete cascade,
  parent_id uuid references public.comments(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 5000),
  created_at timestamptz not null default now()
);

create table if not exists public.post_votes (
  post_id uuid not null references public.posts(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  value smallint not null check (value in (-1, 1)),
  created_at timestamptz not null default now(),
  primary key (post_id, user_id)
);

create table if not exists public.saved_posts (
  post_id uuid not null references public.posts(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (post_id, user_id)
);

create table if not exists public.content_reports (
  id uuid primary key default gen_random_uuid(),
  reporter_id uuid not null references auth.users(id) on delete cascade,
  post_id uuid references public.posts(id) on delete cascade,
  comment_id uuid references public.comments(id) on delete cascade,
  reason text not null check (reason in ('harassment','threat','hate','spam','impersonation','privacy','misleading','other')),
  details text not null default '' check (char_length(details) <= 2000),
  status text not null default 'open' check (status in ('open','reviewing','resolved','dismissed')),
  created_at timestamptz not null default now(),
  constraint report_has_target check (num_nonnulls(post_id, comment_id) = 1)
);

alter table public.signals enable row level security;
alter table public.posts enable row level security;
alter table public.comments enable row level security;
alter table public.post_votes enable row level security;
alter table public.saved_posts enable row level security;
alter table public.content_reports enable row level security;

-- Authenticated pilot members may read public Signals and discussion content.
create policy "Authenticated members read signals" on public.signals
  for select to authenticated using (true);
create policy "Authenticated members create signals" on public.signals
  for insert to authenticated with check (auth.uid() = created_by);

create policy "Authenticated members read posts" on public.posts
  for select to authenticated using (true);
create policy "Members create own posts" on public.posts
  for insert to authenticated with check (auth.uid() = author_id);
create policy "Authors update own posts" on public.posts
  for update to authenticated using (auth.uid() = author_id) with check (auth.uid() = author_id);
create policy "Authors delete own posts" on public.posts
  for delete to authenticated using (auth.uid() = author_id);

create policy "Authenticated members read comments" on public.comments
  for select to authenticated using (true);
create policy "Members create own comments" on public.comments
  for insert to authenticated with check (auth.uid() = author_id);
create policy "Authors update own comments" on public.comments
  for update to authenticated using (auth.uid() = author_id) with check (auth.uid() = author_id);
create policy "Authors delete own comments" on public.comments
  for delete to authenticated using (auth.uid() = author_id);

create policy "Members read own votes" on public.post_votes
  for select to authenticated using (auth.uid() = user_id);
create policy "Members cast own votes" on public.post_votes
  for insert to authenticated with check (auth.uid() = user_id);
create policy "Members change own votes" on public.post_votes
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Members remove own votes" on public.post_votes
  for delete to authenticated using (auth.uid() = user_id);

create policy "Members read own saved posts" on public.saved_posts
  for select to authenticated using (auth.uid() = user_id);
create policy "Members save own posts" on public.saved_posts
  for insert to authenticated with check (auth.uid() = user_id);
create policy "Members unsave own posts" on public.saved_posts
  for delete to authenticated using (auth.uid() = user_id);

-- Reports are private to the reporter. Moderation access needs a separate,
-- explicitly designed moderator role and must not be granted to ordinary members.
create policy "Members submit reports" on public.content_reports
  for insert to authenticated with check (auth.uid() = reporter_id);
create policy "Members read own reports" on public.content_reports
  for select to authenticated using (auth.uid() = reporter_id);

create index if not exists posts_signal_created_idx on public.posts(signal_id, created_at desc);
create index if not exists comments_post_created_idx on public.comments(post_id, created_at);
