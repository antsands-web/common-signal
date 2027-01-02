-- Aster safeguarding foundation: reversible removals, evidence, audit and appeals.
alter table public.posts add column if not exists moderation_status text not null default 'visible' check (moderation_status in ('visible','under_review','removed'));
alter table public.comments add column if not exists moderation_status text not null default 'visible' check (moderation_status in ('visible','under_review','removed'));

drop policy if exists "Authenticated members read posts" on public.posts;
create policy "Authenticated members read visible posts" on public.posts for select to authenticated using (moderation_status = 'visible' or auth.uid() = author_id);
drop policy if exists "Authenticated members read comments" on public.comments;
create policy "Authenticated members read visible comments" on public.comments for select to authenticated using (moderation_status = 'visible' or auth.uid() = author_id);

create table if not exists public.aster_moderation_cases (
 id uuid primary key default gen_random_uuid(),
 content_type text not null check (content_type in ('post','comment')),
 content_id uuid not null,
 author_id uuid not null references auth.users(id) on delete cascade,
 source text not null default 'member_report' check (source in ('member_report','automated_scan','steward_review')),
 status text not null default 'open' check (status in ('open','actioned','dismissed','appealed','reinstated')),
 policy_rule text,
 rationale text,
 confidence numeric(4,3) check (confidence between 0 and 1),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create index if not exists aster_moderation_cases_status_created on public.aster_moderation_cases(status,created_at desc);
create table if not exists public.aster_moderation_actions (
 id uuid primary key default gen_random_uuid(),
 case_id uuid references public.aster_moderation_cases(id) on delete set null,
 content_type text not null check (content_type in ('post','comment')),
 content_id uuid not null,
 actor_id uuid not null references auth.users(id),
 action text not null check (action in ('hide','remove','restore','flag','dismiss')),
 policy_rule text not null,
 rationale text not null,
 confidence numeric(4,3) check (confidence between 0 and 1),
 reversible boolean not null default true,
 created_at timestamptz not null default now()
);
create index if not exists aster_moderation_actions_content on public.aster_moderation_actions(content_type,content_id,created_at desc);
create table if not exists public.aster_moderation_appeals (
 id uuid primary key default gen_random_uuid(),
 action_id uuid not null references public.aster_moderation_actions(id) on delete restrict,
 appellant_id uuid not null references auth.users(id) on delete cascade,
 explanation text not null check (length(trim(explanation)) between 10 and 4000),
 status text not null default 'pending' check (status in ('pending','upheld','overturned')),
 reviewer_id uuid references auth.users(id),
 reviewer_notes text,
 created_at timestamptz not null default now(),
 reviewed_at timestamptz,
 unique(action_id,appellant_id)
);
alter table public.aster_moderation_cases enable row level security;
alter table public.aster_moderation_actions enable row level security;
alter table public.aster_moderation_appeals enable row level security;
revoke all on public.aster_moderation_cases, public.aster_moderation_actions, public.aster_moderation_appeals from anon, authenticated;
grant select,insert,update,delete on public.aster_moderation_cases, public.aster_moderation_actions, public.aster_moderation_appeals to service_role;
