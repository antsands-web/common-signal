-- Return only aggregate vote totals and the requesting member's own vote.
-- Individual vote records remain private under RLS.
drop policy if exists "Authenticated members read community votes" on public.post_votes;
drop policy if exists "Members read own votes" on public.post_votes;
create policy "Members read own votes" on public.post_votes
  for select to authenticated using (auth.uid() = user_id);

create or replace function public.get_post_vote_summaries(requested_post_ids uuid[])
returns table (
  post_id uuid,
  up_count bigint,
  down_count bigint,
  my_vote smallint
)
language sql
stable
security definer
set search_path = ''
as $$
  select
    pv.post_id,
    count(*) filter (where pv.value = 1) as up_count,
    count(*) filter (where pv.value = -1) as down_count,
    coalesce(max(pv.value) filter (where pv.user_id = auth.uid()), 0)::smallint as my_vote
  from public.post_votes as pv
  where pv.post_id = any(coalesce(requested_post_ids, '{}'::uuid[]))
  group by pv.post_id;
$$;

revoke all on function public.get_post_vote_summaries(uuid[]) from public;
revoke all on function public.get_post_vote_summaries(uuid[]) from anon;
grant execute on function public.get_post_vote_summaries(uuid[]) to authenticated;
