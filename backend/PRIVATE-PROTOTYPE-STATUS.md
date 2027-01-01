# The Common Signal — private backend prototype

**Status: schema foundation committed on a development branch. Not deployed. Not accepting members.**

## Scope of this stage
This is a minimal Supabase-compatible data model for a private proof of concept: member profiles, Signals, posts, threaded comments, votes, saved posts and private reports. Authentication credentials are delegated to Supabase Auth; passwords are never stored in application tables.

## Files
- `supabase/migrations/0001_profiles.sql`: profile table and per-member row-level security.
- `supabase/migrations/0002_discussion_core.sql`: Signals, posts, comments, votes, saved posts and reports with row-level security.

## Important limitations
- These migrations have not been run against a live Supabase project.
- No Supabase project, URL, public key, email provider, SMTP configuration or production secrets exist in this repository.
- The policies are a starting point for engineering review, not a complete production authorization model. In particular, moderator workflows, report triage, anti-spam controls, rate limits, email verification enforcement, deletion/export workflows, backups, audit trails and privacy operations remain to be implemented and tested.
- The current schema allows authenticated members to read public discussion content. Anonymous access is not granted.
- Signal creation currently allows any authenticated member; pilot governance and moderation controls must be added before real use.
- Do not use real member data. Do not deploy publicly.

## Next implementation sequence
1. Review migrations and add automated SQL/RLS tests.
2. Obtain explicit approval before provisioning any hosted backend, even a free-tier account or trial.
3. Configure an EU-region private test project, email verification and redirect URLs.
4. Implement a private client with no privileged keys in browser code.
5. Test signup, verification, session handling, profile permissions, post/comment permissions, vote/save permissions and report privacy with synthetic accounts.
6. Add moderator roles and safe report review, audit logging, rate limits and abuse protection.
7. Complete legal controller/contact, privacy notice, processor terms, data retention, deletion/export and backup/restore processes.
8. Only then invite a small founding pilot.

## Cost and approval
No provider account, paid plan, trial, payment method or server is created by these files. Do not incur charges or activate services without the project owner's explicit approval.
