# Backend options and small founding launch plan

**Status: research and implementation plan only. No provider selected, no service provisioned, no production deployment.**

## Project constraints
- Initial target: approximately 100 founding participants.
- No paid hosting, paid trials, payment cards, subscriptions or provider commitments without explicit approval.
- Prefer open standards, exportable data, open-source components and ability to self-host or migrate.
- Keep GitHub Pages available while backend is developed separately.
- Do not collect real credentials until security, privacy, legal-controller and operational requirements are met.
- Verify EU/EEA data region and data-processing terms before storing member information.

## Backend candidates

### Managed services

| Option | Useful capabilities | Free-tier / operational caveats | Portability and independence |
|---|---|---|---|
| Supabase | Managed PostgreSQL, authentication, storage, APIs and row-level security | Free tier currently includes 500 MB database, 1 GB file storage and 5 GB egress; projects may pause after 7 days of low activity; automatic backups are not included on Free. | PostgreSQL is a strong portability foundation. Supabase components are open source, but the managed service remains a provider dependency. |
| Appwrite Cloud | Authentication, database, storage, functions, realtime and hosted sites | Free tier currently includes 2 GB storage, 5 GB bandwidth, 75K monthly active users, 500K database reads and 250K writes; projects pause after 1 week inactivity; free organisation is limited to one member. | Appwrite is open source and can be self-hosted, but managed Cloud creates a provider dependency. |
| Nhost Cloud | PostgreSQL, authentication, GraphQL, storage, functions and realtime | Starter currently offers 1 GB database, 1 GB storage and 5 GB egress; free project pauses after 1 week inactivity; automated backups are part of paid Pro. | PostgreSQL and documented data access support migration; hosted service is still a dependency. |

### Self-hosted option

PocketBase is a compact open-source backend with SQLite, built-in authentication, file uploads, realtime subscriptions and an admin interface. It can run on a small server and gives the project more direct infrastructure control. However, its official documentation warns it is still pre-1.0 and is not recommended for production-critical applications unless maintainers are prepared to handle manual migrations and breaking changes. Self-hosting also means operating the server, backups, email, monitoring, updates and security ourselves.

### Initial assessment
- Supabase is a practical PostgreSQL-based candidate for a development proof of concept, but its free tier is not a dependable always-on public service and it is not the final independence strategy.
- Appwrite offers a broad integrated feature set and a self-hosting path, but its free Cloud tier pauses and its free organisation's one-member limit does not fit collaborative project administration.
- Nhost is another PostgreSQL-based candidate, but its free tier also pauses and has limited storage/egress.
- PocketBase is lightweight and self-hostable, but its own production-readiness warning makes it unsuitable as the default choice for accounts people will rely on.

**No backend provider is approved or selected by this comparison.** Before choosing, verify EU/EEA region availability, data-processing terms, subprocessors, export/restore process, security posture, email delivery, storage costs and exact free-tier terms directly with the provider.

## Recommended implementation sequence

### Phase 0 — decision and safeguards
1. Review this comparison and choose whether to run a temporary private proof of concept.
2. Keep the project repository under its current owner until the organisation/repository transfer is separately resolved.
3. Establish who is legally responsible for processing personal data and a private contact channel.
4. Define data minimisation, retention, account deletion, export, backup and incident response.
5. Verify provider region and terms before creating a project containing personal information.

### Phase 1 — private backend proof of concept
1. Create a test project only after explicit provider choice and confirmation of region/terms.
2. Apply the existing profile schema from backend/supabase/migrations/0001_profiles.sql only in a test environment if Supabase is selected.
3. Configure authentication, email verification, password recovery, redirect allow-list, rate limits and secrets.
4. Test row-level security and ensure privileged keys never reach browser code.
5. Use synthetic test accounts and data only.

### Phase 2 — founding social features
Build and test in this order:
1. Registration, verification, login, logout, session handling and recovery.
2. Profiles, privacy settings, export and deletion.
3. Signals (communities), membership and community rules.
4. Text/link posts, threaded comments and chronological feeds.
5. Reporting, moderation actions, reasons, audit records and appeals.
6. Voting, sorting, search, subscriptions and notifications.
7. Photo uploads with size/type validation, access controls and content reporting.
8. Video links first; native video hosting only after storage, bandwidth, moderation and cost controls are established.
9. Cross-posting with clear attribution to the original post.
10. Federation only after abuse controls, identity disclosures and moderation responsibilities are designed.

### Phase 3 — private pilot for about 100 founding participants
- Invite-only; no unrestricted public registration.
- No sensitive personal information in test content.
- Test on Android and low-bandwidth connections.
- Test backups and restore, export and deletion, account recovery, reporting and appeals.
- Measure database, storage, bandwidth, email and moderation workload.
- Publish known limitations and incident contact.
- Obtain community review before wider launch.

### Phase 4 — public launch decision
Public registration requires a separate go/no-go review confirming:
- Stable hosting and tested restore procedures.
- Appropriate legal controller, privacy contact and published privacy information.
- Security review and abuse protections.
- Operational moderation and appeals.
- Sustainable funding for ongoing storage, bandwidth, email and maintenance.
- Clear provider exit and data portability plan.

## Current implementation status
- Static GitHub Pages website: published.
- Account page: preview only.
- Profile SQL and backend foundation: prepared on branch account-system-foundation; not merged or deployed.
- Backend provider: not selected.
- Backend project: not created.
- Registration: not live.
- Signals, real posts, uploads, cross-posting and voting: not live.
- Public launch: not approved.

## Research references
- Supabase pricing: https://supabase.com/pricing
- Supabase free-project pausing: https://supabase.com/docs/guides/platform/free-project-pausing
- Appwrite pricing: https://appwrite.io/pricing
- Nhost pricing: https://nhost.io/pricing
- PocketBase documentation and production-readiness note: https://pocketbase.io/docs/

Pricing and free-tier limits change. Recheck them before provisioning or launch.


## Additional open-source platform alternatives to keep under review

The initial comparison focused on backend-as-a-service products and PocketBase. That is not enough to decide the social-network foundation. Keep these additional projects in the evaluation:

- **Bonfire** — modular, federated social platform built with Elixir/Phoenix and PostgreSQL. It may offer reusable community and social building blocks. Review extension maturity, Android UX, moderation and operational complexity before considering adoption. Project information: https://bonfirenetworks.org/ and https://github.com/bonfire-networks/bonfire-app
- **CommonPub** — newer ActivityPub-oriented community toolkit using PostgreSQL and a modular TypeScript/Nuxt stack. Its feature set is broader than a Reddit-style forum, so test how much is usable without adopting unrelated complexity. Review project maturity, governance/admin defaults and maintenance carefully. Project: https://github.com/commonpub/commonpub
- **PieFed and Lemmy** — remain the closest community-first candidates for a Reddit-like product experience. Compare actual Android use, moderator workflows, federation controls, export/backup and governance gaps rather than choosing by appearance alone.
- **Custom application** — keep as a fallback only if adapting existing software cannot meet the project's essential privacy, democratic-control, UX or portability requirements.

These are research candidates, not endorsements. A promising repository or feature list is not proof of production readiness. Check release history, security advisories, maintainers, licence, migration/backup procedures and live moderator workflows before any deployment.

The separate [backend-neutral architecture blueprint](BACKEND-NEUTRAL-ARCHITECTURE.md) defines a portable data model and API boundary so that the project can compare these options without becoming locked to one provider.


## Hosting comparison and deployment route

A separate, current hosting comparison now covers cooperative/managed operators, self-managed EU VPS hosting, and Bonfire Mosaic co-design. It includes a common provider-question list, the required privacy/security/exit checks, and staged deployment gates:

- [Hosting Comparison and Implementation Plan](HOSTING-COMPARISON-AND-IMPLEMENTATION-PLAN.md)

The current recommendation is to obtain written cooperative-hosting quotes first, benchmark them against self-managed hosting, and provision nothing until the founder explicitly approves the provider, total cost, data terms and operating responsibilities. No provider has been contacted and no account or server has been created.
