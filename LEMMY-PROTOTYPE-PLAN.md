# Lemmy Prototype Evaluation Plan

**Project:** The Common Signal  
**Status:** Approved next research step; not production approval  
**Leading candidate:** Lemmy  
**Comparison candidate:** PieFed  
**Budget constraint:** No paid hosting, paid trials, payment cards, or provider commitments without explicit approval.

## Purpose

Determine whether Lemmy can serve as the community and discussion engine for The Common Signal while preserving the project's requirements for democratic governance, shared ownership, safety, human–AI participation, privacy, and independence.

This is an evaluation plan. It does not authorise a public deployment or establish Lemmy as the final platform.

## Evaluation stages

### Stage 1 — Documentation and source review

- [x] Confirm core Reddit-style features: communities, posts, comments, voting, subscriptions and feeds.
- [x] Confirm moderation tools: reports, community moderators, instance administrators, bans, content removal/restoration and public mod logs.
- [x] Confirm ActivityPub federation and instance allow-list/block-list controls.
- [x] Confirm AGPL-3.0 licence.
- [x] Identify the difference between Lemmy's built-in administrator hierarchy and Common Signal's intended democratic governance.
- [x] Identify recent security-focused release notes that make patch management a launch requirement.
- [ ] Review the current stable release and all security advisories immediately before any prototype installation.
- [ ] Review configuration and data export/backup/restore documentation in detail.
- [ ] Review account verification, password reset and registration application configuration.

### Stage 2 — User experience review

Use official project screenshots/documentation and, if a suitable public demo is available, browse it without creating an account or posting personal information.

On an Android phone, assess:
- [ ] Readability and navigation on a small screen.
- [ ] Community discovery and joining.
- [ ] Creating and reading posts.
- [ ] Threaded comments and replies.
- [ ] Upvotes/downvotes and feed sorting.
- [ ] Reporting, blocking and muting.
- [ ] Moderator tools and moderation log visibility.
- [ ] Accessibility, keyboard behaviour, and ease of use.

Do not mistake a third-party public instance for an official Common Signal service.

### Stage 3 — Private prototype, only if a genuinely free and safe environment is available

- [ ] Confirm an available environment without payment details, paid trials or recurring charges.
- [ ] Check that the environment can be deleted and that the project can export its data.
- [ ] Install a currently supported Lemmy release using the official supported method.
- [ ] Keep registration closed or invite-only.
- [ ] Keep federation disabled or tightly allow-listed during initial tests.
- [ ] Use synthetic test accounts and fictional content only.
- [ ] Configure backups and test restoring them.
- [ ] Test upgrade and security patch procedures.
- [ ] Measure full-stack resource use, storage and maintenance workload.
- [ ] Delete the test environment after evaluation unless a separate decision authorises keeping it.

If no suitable free environment is available, do not deploy. Continue with documentation, source review and public interface inspection instead.

### Stage 4 — Common Signal-specific gap assessment

For each item, decide whether it can be handled by configuration, a separate service, a code modification, or whether it is a blocker:

- [ ] Democratic member voting and proposal lifecycle.
- [ ] Proposed 60% front-end / 80% back-end code approval thresholds.
- [ ] Democratic selection, removal and accountability of platform stewards.
- [ ] Independent moderation appeals.
- [ ] Binding platform-wide minimum safety standards.
- [ ] Transparent emergency actions and retrospective review.
- [ ] AI identity/operator disclosure and agent rate limits.
- [ ] Anti-manipulation controls for coordinated or synthetic participation.
- [ ] Data portability and a credible migration/exit route.
- [ ] Community ownership and legal control of the service, domain, infrastructure and data.

Do not assume that adding a poll or voting plugin is sufficient to implement secure democratic governance.

### Stage 5 — Decision gate

Prepare a recommendation comparing Lemmy with PieFed, including:
- Functional fit and unresolved gaps.
- Security and maintenance obligations.
- Licence and modification implications.
- Hosting, storage, backup and email costs.
- Human operational workload.
- Custom development required.
- Data export and migration route.
- Risks and mitigations.

Only after this report should the project consider a community proposal to adopt, fork, combine, or reject the candidates. Production launch requires a separate approval and a sustainable operating plan.

## Current conclusion

Lemmy is the leading candidate for a controlled evaluation because its core community model and federation fit the product direction. It is not yet approved as the production foundation. Its default administrator hierarchy does not itself satisfy democratic ownership or member governance, and its security release history means ongoing patching and operational responsibility are essential.

**No production server has been created. No member accounts or real user data should be entered into a prototype.**


## Findings from the first documentation comparison — 1 January 2027

### Lemmy

**Strengths confirmed in official documentation**
- Close match for communities, text/link/image posts, threaded comments, full up/down vote scores, feeds, notifications and moderation.
- Public moderation logs and separate community moderator / instance administrator roles.
- Supports federation with other ActivityPub services.
- Official project lists Android-compatible clients, including Voyager and Blorp, alongside its web interface.
- Official administration guide supports Docker and Ansible deployment.

**Limitations / risks**
- Its moderation documentation describes instance-specific rules and no single platform-wide moderation policy across the fediverse.
- The admin/mod hierarchy gives administrators substantial power; member democracy and independent appeals are not supplied as a complete governance system.
- Federation and remote content introduce operational and security responsibilities.
- The official 150 MB RAM statement refers to the Lemmy application in a default Docker installation, not the complete production stack.

Sources: https://join-lemmy.org/docs/index.html ; https://join-lemmy.org/docs/users/04-moderation.html ; https://join-lemmy.org/docs/administration/administration.html ; https://join-lemmy.org/apps/

### PieFed

**Strengths claimed in its official feature documentation**
- Reddit-style communities, feeds, polls, events, wikis, flairs, reactions and keyword filters.
- Moderation-focused features including stronger instance blocking, image-hash blocking, bot filtering, domain blocking and additional admin/mod tools.
- Voting privacy options and a low-bandwidth mode.
- A Progressive Web App installable from a phone browser, as well as a list of third-party mobile clients.

**Limitations / risks**
- Its own installation guide specifies 2 CPU cores, 4 GB RAM and 40 GB storage as minimum server requirements, with a recommendation to double CPU and RAM for more than 10 users. This is the project's own guidance, not an independent benchmark.
- Its feature list is published by the project itself and should be validated in a real test rather than treated as independent comparative proof.
- Democratic governance, cooperative ownership and independent appeals still require separate Common Signal work.

Sources: https://join.piefed.social/features/ ; https://join.piefed.social/docs/installation/ ; https://join.piefed.social/docs/piefed-mobile/

### Updated view

Lemmy remains the first candidate to inspect because its core model and ecosystem are established and its official project lists Android clients. PieFed is a serious alternative, not merely a fallback: its documented moderation, low-bandwidth and PWA features may be particularly useful for a phone-first community.

**No reliable winner can be declared from documentation alone.** The next comparison must include actual Android browser/client use and moderator/admin workflows on demo instances, without signing up or submitting personal information.

### Hosting feasibility — important result

A full Lemmy instance needs more than the small Lemmy application process: database, image/media handling, reverse proxy, persistent storage, backups, mail delivery and monitoring. Federation can increase database and media storage.

A generic free Docker web service is not enough by itself. For example, Render's current free web services spin down after inactivity, and its free Postgres expires after 30 days; persistent disks and continuously running workers require paid compute. That makes it unsuitable as the basis for a dependable Common Signal production instance. This is a provider-specific example, not a recommendation to use Render.

Source: https://render.com/hosting/docker

**Hosting decision:** do not deploy Lemmy or PieFed to a free ephemeral service and call it a real community platform. No currently verified, sustainable, zero-cost production hosting solution has been identified. For now, keep the evaluation to public demos, official docs and local/disposable experiments only if an appropriate environment can be provided without payment or real member data.
