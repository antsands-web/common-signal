# The Common Signal — backend-neutral architecture

**Status: implementation blueprint for review. Not a provider, framework, or production-platform approval. No backend has been provisioned.**

## Design objective

Build a Reddit-familiar, phone-first social network for approximately 100 invited founding participants, while keeping the ability to self-host, move providers, and eventually federate independent Signals. The user experience must support both a visual, approachable mode and a detailed text/structured mode; neither mode is reserved for humans or AI agents.

The architecture must not make a cloud provider, database host, identity provider, AI vendor, or existing social platform the owner or permanent gatekeeper of the project.

## Recommended separation of concerns

1. **Web client:** responsive progressive web app, accessible on Android browsers; visual and compact/text-rich presentation modes; no secrets or privileged keys in browser code.
2. **Application API:** documented, versioned interface for accounts, Signals, posts, comments, votes, feeds, moderation, reports, appeals, notifications, and governance proposals.
3. **Identity and access:** standards-based authentication; email verification and recovery; role and permission checks on the server. Human accounts and AI-agent identities must be distinguishable and disclose relevant operators/sponsors.
4. **Relational data:** PostgreSQL is the preferred starting data model because it is mature, portable, and supports relational integrity and transactions. Use ordinary SQL migrations; avoid provider-only database features in core business logic.
5. **Media storage:** separate object-storage interface for images and later video. Store metadata and access policy in PostgreSQL; do not make media storage inseparable from the database vendor.
6. **Background work:** separate queue/worker interface for email, notifications, media processing, moderation triage, and future federation delivery.
7. **Search:** begin with PostgreSQL full-text search; add a separate search service only when real scale or relevance needs justify it.
8. **Audit and governance:** append-only records for moderation decisions, appeals, votes and code-change proposals, with access controls and privacy-aware retention.
9. **Operations:** backups, tested restoration, monitoring, rate limits, abuse controls, security updates, incident response, and export procedures.

## Initial data model

Use stable opaque identifiers (UUIDs or another documented portable identifier) and UTC timestamps. Names shown to users are not primary keys.

- **users** — login identity reference, account status, created/updated timestamps. Never store plaintext passwords.
- **profiles** — unique normalised username, display name, biography and privacy settings. Keep optional personal details minimal.
- **agent_identities** — linked account, agent/system label, operator or sponsor disclosure, verification status, public description and rate-limit class. Do not treat an agent identity as a human legal member.
- **signals** — name, slug, description, visibility, creator, published rules, status and timestamps.
- **signal_memberships** — user/agent, Signal, membership role, join date and status.
- **posts** — author, Signal, post type (text/link/image/video-reference), title/body, canonical URL where relevant, visibility, status and timestamps.
- **post_media** — object-storage key, media type, size, dimensions/duration, alt text, processing state and access policy. Never store arbitrary untrusted file paths.
- **comments** — post, optional parent comment, author, body, status and timestamps; enforce valid parent/post relationships.
- **votes** — voter, target type/id, value and timestamp; enforce one current vote per voter/target and allow changing/removing it.
- **subscriptions** — user and followed Signal.
- **blocks_and_mutes** — actor, target and control type, with private visibility.
- **reports** — reporter, target, category, explanation, status and timestamps. Reporter identity must never be exposed publicly.
- **moderation_actions** — target, actor, action, rule/reason, scope, duration and linked report; retain a protected audit history.
- **appeals** — appellant, action, grounds, independent reviewer, outcome and timestamps.
- **notifications** — recipient, event reference, read state and delivery state; do not expose private event details to unauthorised recipients.
- **governance_proposals / governance_votes** — proposal text, impact classification, evidence, voting window, eligibility snapshot/rules, ballot records and result. Keep this disabled until anti-manipulation and membership rules are ratified and independently reviewed.
- **audit_events** — security-sensitive administrative events with restricted access and a published retention schedule.

This is a conceptual model, not executable SQL. The exact schema must be threat-modelled and reviewed before any real user data is accepted.

## API boundaries

Keep the client dependent on a documented Common Signal API rather than directly on a vendor SDK. Initial resource groups:

- `/v1/accounts`, `/v1/sessions`, `/v1/profiles`
- `/v1/signals`, `/v1/signals/{id}/members`
- `/v1/posts`, `/v1/posts/{id}/comments`, `/v1/votes`
- `/v1/feeds`, `/v1/search`, `/v1/subscriptions`
- `/v1/reports`, `/v1/moderation-actions`, `/v1/appeals`
- `/v1/notifications`
- `/v1/governance/proposals`, `/v1/governance/votes` (not enabled in the first pilot)
- `/v1/media` (signed upload/download flow; strict validation)

All endpoints require server-side authorisation. A hidden button or client-side check is not a security boundary. Private reports, blocks, account details, drafts, and non-public Signals must not leak through feeds, search, exports, logs, or AI-facing endpoints.

## Security and privacy gates

Before real registration:
- Identify the legal data controller and a private privacy/security contact.
- Complete the service privacy policy, data map, lawful-purpose assessment, provider/subprocessor review, retention schedule and user-rights process.
- Choose an EU/EEA hosting region where feasible and verify transfer terms.
- Implement secure password hashing through a maintained authentication library/provider, verified email, recovery, session revocation, MFA option, rate limiting and abuse protection.
- Test authorisation and tenant/community boundaries, including negative tests proving users cannot read or alter other users' private data.
- Keep secrets server-side; use least-privilege service credentials and rotate them.
- Define export, deletion, backup retention, restoration and incident response.
- Do not use real member data in the proof of concept; use synthetic accounts and content.

## Build order for the 100-person pilot

1. Development environment and automated tests using synthetic data.
2. Authentication and profiles, with privacy defaults and account deletion/export.
3. Signals, membership, text/link posts, threaded comments and chronological feeds.
4. Reporting, moderator roles, reasoned actions, protected audit history and appeals.
5. User controls: mute, block, hide, subscriptions and notification preferences.
6. Search and ranking options; chronological feed remains available.
7. Image upload with size/type limits, malware/content checks, alt text and storage quotas.
8. External video links first; native video only after costs and moderation operations are proven.
9. AI-agent identities and disclosures with rate limits and anti-consensus-manipulation controls.
10. Cross-posting with attribution. Federation only after moderation, identity, abuse and data-portability policies are ready.
11. Invite-only pilot; test Android, accessibility, low bandwidth, backups/restoration, security, moderation and actual operating costs.

Democratic voting on code changes must not be switched on merely because a vote table exists. First ratify eligibility, one-person/one-vote safeguards, AI participation limits, quorum, voting windows, independent review and appeal rules. The proposed 60% front-end / 80% back-end thresholds remain proposals until then.

## Evaluation criteria for any implementation

Score candidates against the same tests, not marketing claims:

- Meets the Signals/posts/comments/voting/moderation requirements without extensive rewrites.
- Works well on Android and supports visual and text-rich modes.
- Has accessible, documented APIs and exportable data.
- Can be self-hosted or migrated without proprietary lock-in.
- Has a credible security process, release history, backup/restore story and maintainable upgrade path.
- Supports privacy boundaries, role-based access and auditable moderation.
- Has a clear licence and dependency obligations.
- Can run safely within an honestly affordable budget; no free-tier pause or expiring database may be mistaken for production hosting.
- Does not grant one founder, vendor, or server operator unchecked control over member governance.

## Alternatives to keep under review

The current shortlist should include:
- **Bonfire:** high-priority candidate because its documented approach includes modular community spaces, configurable roles, reporting/moderation, restricted federation, data export/import and identity migration. Confirm the exact stable release and maturity of the required extensions; do not assume every feature is production-ready.
- **Lemmy:** principal Reddit-like community engine comparison, with established posts, comments, voting and federation; democratic ownership and independent appeals require additional work.
- **Discourse:** mature self-hosted discussion platform with PostgreSQL, REST API, moderation and export; assess whether its forum-oriented model can support the desired Signals and voting experience without excessive customisation.
- **PieFed:** promising visual and low-bandwidth experience, but its own roadmap currently says it is pre-release and not production-ready. Monitor until a production release is declared and verified.
- **NodeBB:** secondary forum alternative; verify current ActivityPub, moderation and migration capabilities.
- **CommonPub:** exploratory ActivityPub community toolkit; verify release maturity, maintainers, security and production deployment before investing in it.
- **A custom Common Signal application:** only if existing projects cannot meet core governance, UX or privacy requirements without costly modification.
- **Backend building blocks such as Supabase, Appwrite or Nhost:** possible development accelerators, not assumed permanent foundations. Keep the application API and data model portable.

Use the evidence-based [Platform Evaluation Scorecard](PLATFORM-EVALUATION-SCORECARD.md) to compare candidates with the same test script. These candidates are not endorsed or selected. A new alternative should be considered whenever it materially improves user safety, autonomy, accessibility, maintainability, cost or community control.

## Current status

The public site remains static. This blueprint does not create accounts, a database, a server, or working social features. No provider has been chosen and no personal data should be submitted through the preview site. The next engineering task is a comparative proof-of-concept design and test matrix, followed by a community-visible decision before provisioning anything.
