-- Create the minimal public profile automatically when Supabase Auth creates a user.
-- The browser never receives database privileges beyond the existing RLS policies.
create or replace function public.handle_new_common_signal_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, username, display_name)
  values (
    new.id,
    new.raw_user_meta_data ->> 'username',
    coalesce(new.raw_user_meta_data ->> 'display_name', new.raw_user_meta_data ->> 'username')
  );
  return new;
end;
$$;

drop trigger if exists on_common_signal_user_created on auth.users;
create trigger on_common_signal_user_created
  after insert on auth.users
  for each row execute function public.handle_new_common_signal_user();

revoke all on function public.handle_new_common_signal_user() from public, anon, authenticated;
