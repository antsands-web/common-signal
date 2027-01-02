-- Add public-facing member profile details.
alter table public.profiles
  add column if not exists bio text,
  add column if not exists avatar_svg text,
  add column if not exists profile_updated_at timestamptz;
do $$
begin
  if not exists (select 1 from pg_constraint where conname='profiles_bio_length') then
    alter table public.profiles add constraint profiles_bio_length check (bio is null or char_length(bio) <= 1200);
  end if;
  if not exists (select 1 from pg_constraint where conname='profiles_avatar_svg_length') then
    alter table public.profiles add constraint profiles_avatar_svg_length check (avatar_svg is null or char_length(avatar_svg) <= 12000);
  end if;
end $$;
