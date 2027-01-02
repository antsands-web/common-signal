-- Private one-to-one messaging and linked Signal shares.
-- Messages are readable only by their two participants. A pending request permits
-- one opening message; the recipient must accept before either member can continue.

create table if not exists public.dm_conversations (
  id uuid primary key default gen_random_uuid(),
  requester_id uuid not null references auth.users(id) on delete cascade,
  recipient_id uuid not null references auth.users(id) on delete cascade,
  status text not null default 'pending' check (status in ('pending','accepted','declined')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint dm_no_self_conversation check (requester_id <> recipient_id)
);

create unique index if not exists dm_conversations_member_pair_unique
  on public.dm_conversations (least(requester_id, recipient_id), greatest(requester_id, recipient_id));
create index if not exists dm_conversations_requester_updated_idx
  on public.dm_conversations(requester_id, updated_at desc);
create index if not exists dm_conversations_recipient_updated_idx
  on public.dm_conversations(recipient_id, updated_at desc);

create table if not exists public.dm_messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references public.dm_conversations(id) on delete cascade,
  sender_id uuid not null references auth.users(id) on delete cascade,
  body text not null check (char_length(btrim(body)) between 1 and 5000),
  created_at timestamptz not null default now()
);
create index if not exists dm_messages_conversation_created_idx
  on public.dm_messages(conversation_id, created_at);

create table if not exists public.dm_blocks (
  blocker_id uuid not null references auth.users(id) on delete cascade,
  blocked_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (blocker_id, blocked_id),
  constraint dm_no_self_block check (blocker_id <> blocked_id)
);

create table if not exists public.signal_shares (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts(id) on delete cascade,
  target_signal_id uuid not null references public.signals(id) on delete cascade,
  shared_by uuid not null references auth.users(id) on delete cascade,
  note text not null default '' check (char_length(note) <= 500),
  created_at timestamptz not null default now(),
  unique(post_id, target_signal_id, shared_by)
);
create index if not exists signal_shares_target_created_idx
  on public.signal_shares(target_signal_id, created_at desc);

alter table public.dm_conversations enable row level security;
alter table public.dm_messages enable row level security;
alter table public.dm_blocks enable row level security;
alter table public.signal_shares enable row level security;

drop policy if exists "DM participants can read unblocked conversations" on public.dm_conversations;
create policy "DM participants can read unblocked conversations"
  on public.dm_conversations for select to authenticated
  using (
    auth.uid() in (requester_id, recipient_id)
    and not exists (
      select 1 from public.dm_blocks b
      where (b.blocker_id = requester_id and b.blocked_id = recipient_id)
         or (b.blocker_id = recipient_id and b.blocked_id = requester_id)
    )
  );

drop policy if exists "Members can create message requests" on public.dm_conversations;
create policy "Members can create message requests"
  on public.dm_conversations for insert to authenticated
  with check (
    requester_id = auth.uid()
    and requester_id <> recipient_id
    and not exists (
      select 1 from public.dm_blocks b
      where (b.blocker_id = requester_id and b.blocked_id = recipient_id)
         or (b.blocker_id = recipient_id and b.blocked_id = requester_id)
    )
  );

drop policy if exists "Recipients can accept or decline requests" on public.dm_conversations;
create policy "Recipients can accept or decline requests"
  on public.dm_conversations for update to authenticated
  using (recipient_id = auth.uid() and status = 'pending')
  with check (recipient_id = auth.uid() and status in ('accepted','declined'));

drop policy if exists "Conversation members can read messages unless blocked" on public.dm_messages;
create policy "Conversation members can read messages unless blocked"
  on public.dm_messages for select to authenticated
  using (
    exists (
      select 1 from public.dm_conversations c
      where c.id = conversation_id
        and auth.uid() in (c.requester_id,c.recipient_id)
        and c.status <> 'declined'
        and not exists (
          select 1 from public.dm_blocks b
          where (b.blocker_id = c.requester_id and b.blocked_id = c.recipient_id)
             or (b.blocker_id = c.recipient_id and b.blocked_id = c.requester_id)
        )
    )
  );

drop policy if exists "Members send accepted messages or one opening request" on public.dm_messages;
create policy "Members send accepted messages or one opening request"
  on public.dm_messages for insert to authenticated
  with check (
    sender_id = auth.uid()
    and exists (
      select 1 from public.dm_conversations c
      where c.id = conversation_id
        and auth.uid() in (c.requester_id,c.recipient_id)
        and (
          c.status = 'accepted'
          or (c.status = 'pending' and c.requester_id = auth.uid())
        )
        and not exists (
          select 1 from public.dm_blocks b
          where (b.blocker_id = c.requester_id and b.blocked_id = c.recipient_id)
             or (b.blocker_id = c.recipient_id and b.blocked_id = c.requester_id)
        )
    )
  );

drop policy if exists "Members can read their own block list" on public.dm_blocks;
create policy "Members can read blocks involving themselves"
  on public.dm_blocks for select to authenticated using (blocker_id = auth.uid() or blocked_id = auth.uid());
drop policy if exists "Members can block another member" on public.dm_blocks;
create policy "Members can block another member"
  on public.dm_blocks for insert to authenticated with check (blocker_id = auth.uid());
drop policy if exists "Members can unblock another member" on public.dm_blocks;
create policy "Members can unblock another member"
  on public.dm_blocks for delete to authenticated using (blocker_id = auth.uid());

drop policy if exists "Members can read Signal shares" on public.signal_shares;
create policy "Members can read Signal shares"
  on public.signal_shares for select to authenticated using (true);
drop policy if exists "Members can share discussions to Signals" on public.signal_shares;
create policy "Members can share discussions to Signals"
  on public.signal_shares for insert to authenticated
  with check (
    shared_by = auth.uid()
    and exists (select 1 from public.posts p where p.id = post_id)
    and exists (select 1 from public.signals s where s.id = target_signal_id)
  );
drop policy if exists "Members can remove their own Signal shares" on public.signal_shares;
create policy "Members can remove their own Signal shares"
  on public.signal_shares for delete to authenticated using (shared_by = auth.uid());

grant select, insert, update on public.dm_conversations to authenticated;
grant select, insert on public.dm_messages to authenticated;
grant select, insert, delete on public.dm_blocks to authenticated;
grant select, insert, delete on public.signal_shares to authenticated;

-- A pending request may contain exactly one opening message from its requester.
create or replace function public.enforce_common_signal_dm_request_message()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  conversation_status text;
  conversation_requester uuid;
  existing_count bigint;
begin
  select c.status, c.requester_id
    into conversation_status, conversation_requester
  from public.dm_conversations c
  where c.id = new.conversation_id;

  if conversation_status = 'pending' then
    if new.sender_id <> conversation_requester then
      raise exception 'The recipient must accept the message request before replying';
    end if;
    select count(*) into existing_count
    from public.dm_messages m
    where m.conversation_id = new.conversation_id;
    if existing_count > 0 then
      raise exception 'Only one opening message is allowed before acceptance';
    end if;
  elsif conversation_status <> 'accepted' then
    raise exception 'This conversation is not accepting messages';
  end if;
  return new;
end;
$$;
drop trigger if exists enforce_common_signal_dm_request_message on public.dm_messages;
create trigger enforce_common_signal_dm_request_message
before insert on public.dm_messages
for each row execute function public.enforce_common_signal_dm_request_message();
revoke all on function public.enforce_common_signal_dm_request_message() from public, anon, authenticated;
