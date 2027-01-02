-- Allow signed-in members to see public usernames and aggregate community votes.
-- profiles contains only public profile fields; credentials and email remain in Supabase Auth.
drop policy if exists "Members can read their own profile" on public.profiles;
drop policy if exists "Authenticated members can read public profiles" on public.profiles;
create policy "Authenticated members can read public profiles"
  on public.profiles for select to authenticated using (true);

drop policy if exists "Members read own votes" on public.post_votes;
drop policy if exists "Authenticated members read community votes" on public.post_votes;
create policy "Authenticated members read community votes"
  on public.post_votes for select to authenticated using (true);
