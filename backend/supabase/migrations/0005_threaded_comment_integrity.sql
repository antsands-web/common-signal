alter table public.comments add column if not exists updated_at timestamptz not null default now();

-- Ensure threaded replies cannot point to a comment on a different post.
create or replace function public.validate_common_signal_comment_parent()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.parent_id is not null and not exists (
    select 1 from public.comments parent
    where parent.id = new.parent_id and parent.post_id = new.post_id
  ) then
    raise exception 'Parent comment must belong to the same post';
  end if;
  return new;
end;
$$;
drop trigger if exists validate_common_signal_comment_parent on public.comments;
create trigger validate_common_signal_comment_parent
before insert or update of parent_id, post_id on public.comments
for each row execute function public.validate_common_signal_comment_parent();

create index if not exists comments_parent_created_idx
  on public.comments(parent_id, created_at);
