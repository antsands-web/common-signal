create table if not exists public.aster_processed_messages (
  source_message_id uuid primary key references public.dm_messages(id) on delete cascade,
  created_at timestamptz not null default now()
);
alter table public.aster_processed_messages enable row level security;
revoke all on public.aster_processed_messages from anon, authenticated;
grant select, insert, delete on public.aster_processed_messages to service_role;