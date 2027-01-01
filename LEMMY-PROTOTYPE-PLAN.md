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
