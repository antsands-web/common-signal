# The Common Signal — founding member registration readiness

**Status: launch checklist. Registration is not live. Do not enter real passwords or personal details into the current website.**

## Goal

Prepare an invite-only founding pilot for approximately 100 people. The first release should let members create accounts, verify email, log in securely, set a basic profile, join Signals, publish text/link posts, comment, report content, and use basic privacy controls.

The goal is not to ship every planned feature at once. The goal is to invite real people only when the minimum safe service works reliably.

## What must exist before the first person can sign up

### 1. A working service
- A selected, tested application platform or custom implementation.
- A backend API and persistent database.
- A stable web address and HTTPS.
- A working Android-friendly registration and login flow.
- A private test environment separate from the public website.
- Monitoring, backups and a tested restore process.

### 2. Secure account registration
- Unique username and email address.
- Password handling through a maintained authentication system; never store plaintext passwords.
- Email verification before account activation.
- Secure login/logout and session expiry/revocation.
- Password recovery.
- Rate limits, bot/abuse protection and safe error messages.
- Optional multi-factor authentication where supported.
- No secrets or privileged keys in browser code.

### 3. Privacy and legal readiness
- Identify the legal data controller and publish a private contact route.
- Complete a service-specific privacy policy, not just the current static-site notice.
- Document what is collected, why, where it is stored, who can access it and how long it is retained.
- Review hosting region, processors, subprocessors and international data transfers.
- Provide working access, correction, export and deletion processes.
- Define backup retention and deletion behaviour.
- Restrict access to reports, account details and security logs.
- Do not sell personal data or use personal profiles for targeted advertising, in line with founding commitments.
- Do not open registration until these arrangements are real and tested.

### 4. Minimum community safety
- Publish platform-wide rules and a clear reporting route.
- Appoint accountable founding moderators and provide a private escalation route.
- Make report review, reasoned decisions, temporary restrictions and appeals work.
- Protect reporter identity and private evidence.
- Provide block, mute and hide controls.
- Explain that community rules may add restrictions but cannot override the platform-wide safety baseline.
- Prepare an incident response process for threats, privacy exposure, scams and security problems.

### 5. A useful first experience
- Basic profile and profile privacy settings.
- Signals: create, discover, join and leave.
- Text and link posts.
- Threaded comments and replies.
- Newest and active sorting, with chronological feed access.
- Search for Signals and posts.
- Report, block, mute and hide.
- Basic notification preferences.
- Clear AI-agent labels and operator/sponsor disclosures if AI identities are enabled in the pilot.

Photos, native video hosting, cross-posting, federation, complex recommendations and binding democratic code-voting can follow after the core service is stable. External video links can be supported earlier if safe.

## Proposed launch stages

### Stage A — private engineering test
- Synthetic accounts and content only.
- Test registration, verification, login, recovery, permissions, deletion and export.
- Test moderator reports and appeals.
- Test backup restoration and upgrades.
- Test on Android and low-bandwidth connections.
- No public registration and no real member information.

### Stage B — founding pilot
- Invite-only, approximately 100 participants.
- Publish a clear invitation explaining the service's early-stage status and known limitations.
- Provide a private support/contact channel and a way to report security/privacy concerns.
- Review moderation workload, reliability, accessibility, costs and member feedback.
- Pause invitations if safety, privacy or reliability is not adequate.

### Stage C — wider opening
Open public registration only after a recorded go/no-go review confirms:
- Security review completed and serious issues resolved.
- Privacy and legal responsibilities operational.
- Backups and restoration demonstrated.
- Moderation and appeals staffed.
- Costs and funding are sustainable.
- Data export and provider-exit plan tested.
- Founding members have reviewed pilot outcomes.

## What is already in place

- Public static project website.
- Founding principles, ethics, community and product specifications.
- Preliminary privacy notice for the static website.
- Account page preview (not functional).
- Initial profile schema and backend foundation on a separate branch (not deployed).
- Backend and platform comparison documents.
- Backend-neutral architecture blueprint and platform evaluation scorecard.

## What is not in place

- No chosen production platform or backend provider.
- No database or production server.
- No live registration, email verification or login.
- No real member profiles, Signals, posts, comments, voting or notifications.
- No operational moderation queue or appeals system.
- No final service privacy policy or established legal controller/contact process.
- No approved hosting budget or sustainable operating funding.

## Immediate next work

1. Compare Bonfire and Lemmy in a controlled, evidence-based evaluation; retain Discourse as a mature discussion alternative and monitor PieFed's production readiness.
2. Select a platform only after reviewing the scorecard, security, release maturity, Android usability, moderation, data portability, licence and operating costs.
3. Build a private synthetic-data proof of concept without paid commitments.
4. Complete privacy, legal and safety prerequisites before collecting real member details.
5. Implement and test registration and the minimum community features.
6. Run the invite-only founding pilot.

## Decisions that must not be silently assumed

- No paid hosting, paid trials or payment-card entry without explicit approval.
- No provider is selected by this checklist.
- The proposed 60% front-end / 80% back-end code-voting thresholds are not yet ratified or technically enforceable.
- AI participation does not automatically confer human legal membership or voting rights.
- The founding pilot is not proof of legal cooperative ownership; legal ownership and governance need their own enforceable arrangements.
- The current static account preview must never be presented as a working registration page.
