-- Reduce moderation-related client privileges and prevent duplicate active cases.
revoke all on table public.content_reports from public, anon;
revoke update, delete, truncate, references, trigger on table public.content_reports from authenticated;
grant select, insert on table public.content_reports to authenticated;

revoke all on table public.aster_moderation_cases, public.aster_moderation_actions, public.aster_moderation_appeals from public, anon, authenticated;
grant select, insert, update, delete on table public.aster_moderation_cases, public.aster_moderation_actions, public.aster_moderation_appeals to service_role;

create unique index if not exists aster_one_active_case_per_content
on public.aster_moderation_cases(content_type, content_id)
where status in ('open','actioned','appealed');
