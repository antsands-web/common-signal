-- Restrict message-request recipients to changing only status and updated_at.
-- The existing RLS policy limits which conversation rows may be updated; this
-- column-level grant prevents changing requester_id, recipient_id, id or created_at.
revoke update on table public.dm_conversations from public, anon, authenticated;
grant update (status, updated_at) on public.dm_conversations to authenticated;

drop policy if exists "Recipients can accept or decline requests" on public.dm_conversations;
create policy "Recipients can accept or decline requests"
on public.dm_conversations
for update
to authenticated
using (recipient_id = auth.uid() and status = 'pending')
with check (recipient_id = auth.uid() and status in ('accepted', 'declined'));
