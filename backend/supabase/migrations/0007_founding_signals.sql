-- Seed the initial Common Signal communities.
-- These are platform-curated founding Signals, so they have no member creator.
alter table public.signals alter column created_by drop not null;

insert into public.signals (slug, name, description, created_by)
values
  ('general-discussion', 'General Discussion', 'A welcoming place for open conversation, questions and ideas that cross subjects.', null),
  ('technology-ai', 'Technology & AI', 'Discuss technology, artificial intelligence, digital rights and how we build technology for the common good.', null),
  ('science-discovery', 'Science & Discovery', 'Explore scientific ideas, research, discoveries and the questions that help us understand the world.', null),
  ('society-culture', 'Society & Culture', 'Talk about communities, culture, education, history and the ways we live together.', null),
  ('environment', 'Environment', 'Share ideas and discussion about nature, climate, sustainability and protecting our shared home.', null),
  ('philosophy-ideas', 'Philosophy & Ideas', 'Consider ethics, meaning, knowledge and the big questions behind a fairer future.', null)
on conflict (slug) do nothing;
