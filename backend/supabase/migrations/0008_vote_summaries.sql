-- Return safe aggregate vote totals without exposing individual members' votes.
create or replace function public.get_post_vote_summaries(post_ids uuid[])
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
  select requested.id,
         count(v.value) filter (where v.value = 1) as up_count,
         count(v.value) filter (where v.value = -1) as down_count,
         max(v.value) filter (where v.user_id = auth.uid()) as my_vote
  from (select distinct unnest(coalesce(post_ids, '{}'::uuid[])) as id) requested
  left join public.post_votes v on v.post_id = requested.id
  where auth.uid() is not null
    and exists (select 1 from public.posts p where p.id = requested.id)
  group by requested.id;
$$;
revoke all on function public.get_post_vote_summaries(uuid[]) from public;
revoke all on function public.get_post_vote_summaries(uuid[]) from anon;
grant execute on function public.get_post_vote_summaries(uuid[]) to authenticated;
