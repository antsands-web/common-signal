create table if not exists public.aster_proposals (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) between 8 and 160),
  category text not null check (category in ('design','experience','community','technical','safety')),
  summary text not null check (char_length(summary) between 30 and 1800),
  rationale text not null check (char_length(rationale) between 30 and 2200),
  benefits text not null check (char_length(benefits) between 10 and 1200),
  tradeoffs text not null check (char_length(tradeoffs) between 10 and 1200),
  priority text not null default 'medium' check (priority in ('low','medium','high')),
  status text not null default 'open' check (status in ('open','discussing','accepted','declined','implemented')),
  created_by uuid not null references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.aster_proposals enable row level security;
drop policy if exists "Authenticated members can read Aster proposals" on public.aster_proposals;
create policy "Authenticated members can read Aster proposals" on public.aster_proposals for select to authenticated using (true);
revoke all on public.aster_proposals from anon, authenticated;
grant select on public.aster_proposals to authenticated;
grant select,insert,update,delete on public.aster_proposals to service_role;
