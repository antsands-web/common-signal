-- Let a requester cancel their own pending request so a fresh request can be sent.
drop policy if exists "Requesters can cancel pending requests" on public.dm_conversations;
create policy "Requesters can cancel pending requests"
on public.dm_conversations for delete to authenticated
using (requester_id = auth.uid() and status = 'pending');
grant delete on public.dm_conversations to authenticated;
