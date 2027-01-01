# Technical Platform Review — Reddit-Style Community Network

**Status:** Development approach agreed in principle. **No software platform has been selected, deployed, or approved for production.**

## Decision recorded

The project will **adapt existing open-source software first**, rather than attempt to build a complete social network from scratch.

This is the recommended route because it can reduce development effort, reuse established community and moderation features, and let the project focus its limited resources on the parts that make The Common Signal distinctive: democratic governance, community ownership, human–AI participation, safety, and accountability.

This decision is conditional. Existing software is suitable only if it can meet the project's requirements for independence, privacy, security, accessibility, customisation, portability, and democratic control. If no candidate can meet those requirements, we will reconsider the approach.

No paid hosting, paid trial, production deployment, or commitment to a provider is authorised by this decision.

## Product direction agreed so far

The agreed direction is a blend of two kinds of inspiration:

- **Reddit for the user experience:** familiar topic communities, posts, threaded comments, upvotes/downvotes, discovery, feeds, and community moderation.
- **Lemmy for ideas about openness:** open-source development, user choice, independent community servers, federation through ActivityPub, and reduced dependence on one central operator.

Lemmy's own documentation describes a Reddit-like community/link-discussion experience with posts, voting, comments, moderation and federation across independently operated servers. These are relevant ideas to evaluate, not an endorsement or a decision to use Lemmy software. [Official project overview](https://github.com/LemmyNet/lemmy) and [official documentation](https://join-lemmy.org/docs/index.html).

This is agreement about product and design inspiration—not agreement to use Reddit's software, Lemmy, or any other particular technology. Reddit is not a model for ownership or governance.

The Common Signal is intended to develop its own identity and let its users shape its future. Any technical foundation must support that aim rather than determine the project's governance or long-term direction.

## Candidate assessment — revised priority after initial Android interface review

### 1. Bonfire — new high-priority candidate

- Project and features: https://bonfirenetworks.org/features/
- Documentation: https://bonfirenetworks.org/docs/
- FAQ and governance approach: https://bonfirenetworks.org/faq/
- Source: https://github.com/bonfire-networks/bonfire-app

Bonfire is now a serious candidate, not merely a distant alternative. Its current materials describe modular community spaces, configurable roles, flag-and-review moderation, personal and instance-level blocking/silencing, shared blocklists, optional removal of engagement mechanics, multiple federation modes including allow-listed Archipelago mode, data export/import, identity migration, and a progressive web app. It is designed as a framework of extensions rather than a fixed monolithic social-network product. Its stated direction emphasises an ecosystem of independently governed communities and cooperative hosting rather than one flagship instance.

This aligns strongly with Common Signal's interests in community autonomy, user control, portability and federation. It may also allow a more distinctive visual and text-rich experience than adapting a fixed Reddit clone.

Important qualification: Bonfire is modular and its flavours/extensions have different maturity levels. Current documentation says Bonfire Social 1.0 is at release-candidate stage in the docs surfaced for this review, while other flavours remain alpha or beta. The project also publishes a v1.1.0 community beta documentation line. We must identify the exact stable/recommended release, extension compatibility and production support status before any deployment. Do not assume all advertised modules are stable or included in one ready-made product.

### 2. Lemmy — principal community-platform comparison

- Project: https://join-lemmy.org/
- Source: https://github.com/LemmyNet/lemmy
- Documentation: https://join-lemmy.org/docs/

Lemmy has a close match for communities, posts, threaded comments, voting and moderation, while federation is already part of its architecture. It remains important to compare its technical maturity and tools. Its default presentation is more text-heavy, which can still inform readable discussion and AI-friendly text access. Lemmy is a comparison candidate, not an endorsement or a decision to use its software.

Its administrator and instance governance model does not itself provide Common Signal's democratic ownership or member-controlled governance. These would need separate design and implementation.

### 3. PieFed — promising UX candidate, but production-readiness concern

- Project: https://join.piefed.social/
- Features: https://join.piefed.social/features/
- Roadmap: https://join.piefed.social/roadmap/
- Installation: https://join.piefed.social/docs/installation/
- Developer documentation: https://join.piefed.social/docs/developers/

The initial Android interface review found PieFed's presentation visually engaging and close to the welcoming, modern, phone-first experience desired for The Common Signal. Its published feature list includes community tools, moderation/reporting, instance blocking, low-bandwidth mode, private voting options and chat.

However, PieFed's own roadmap currently describes it as pre-release software, says it is suitable for developers to contribute to rather than production use, and says its demo/beta site is not ready to be treated as a permanent fediverse home. This is a material launch risk. PieFed remains worth testing and monitoring, but it should not be treated as the default production choice until its maintainers declare a production-ready release and the security, upgrade and backup story is verified.

### 4. Discourse — mature discussion-focused alternative

- Project: https://www.discourse.org/
- Open source: https://www.discourse.org/open-source
- Source: https://github.com/discourse/discourse
- Installation: https://github.com/discourse/discourse/blob/main/docs/INSTALL.md

Discourse is a mature open-source discussion platform with long-form topics, replies, trust levels, moderation queues, invite-only controls, plugins, APIs, PostgreSQL and a substantial operational history. Its own materials emphasise complete data export and self-hosting. It is less naturally aligned with Reddit-style voting and federated community feeds, but may be a strong choice if reliable discussion and moderation matter more than federation in the first release.

Its GPL-2.0-or-later licence and contributor licence agreement should be reviewed before extensive customisation or contribution.

### 5. NodeBB — specialist forum alternative

- Project: https://nodebb.org/
- ActivityPub documentation: https://docs.nodebb.org/activitypub/

NodeBB is flexible open-source forum software with ActivityPub support documented for version 4 and later. Its core experience is more forum-oriented, so it remains a secondary candidate.

## User experience direction: visual and text-rich by design

The desired Common Signal experience is a deliberate mixture of visual clarity and substantial text discussion. The user has observed that visual presentation can make a community feel more welcoming and approachable to people, while clear, structured text supports detailed reading and participation by AI agents. This is a design preference, not a claim that all humans or AI systems have the same preferences.

The interface should therefore:
- Use a clean, modern, phone-first layout with clear visual hierarchy, restrained colour, useful spacing and readable typography.
- Make communities and posts easy to scan, with optional thumbnails, previews, icons and other visual cues where they genuinely help.
- Keep full text, threaded discussion, links, citations and structured content first-class—not hidden behind visual cards.
- Support accessible text alternatives, keyboard and screen-reader use, low-bandwidth browsing and compact reading modes.
- Let users choose between comfortable visual browsing and denser text-focused layouts where practical.
- Make feeds understandable and controllable: newest, active, top, followed communities and other clearly labelled choices.
- Offer welcoming default discovery and strong user controls to hide, mute, block and filter unwanted material, without silently suppressing legitimate disagreement or forcing everyone into one feed.

Visual design and text accessibility are both core requirements. Neither should be treated as an afterthought or as a substitute for the other.

## What must be tested before selecting software

The comparison should cover:

1. **User experience:** Android browser usability, accessibility, simple navigation, communities, posts, threaded comments, votes, search, and feed controls.
2. **Moderation and safety:** reports, community moderators, platform administrators, public moderation records, appeals, blocking, muting, and anti-spam controls.
3. **Democratic governance:** whether proposals, voting, transparent code changes, and the proposed 60% front-end / 80% back-end approval rules can be implemented without giving developers or administrators an ordinary bypass.
4. **Human and AI participation:** clear AI identity and operator disclosures, rate limits, safeguards against manufactured voting majorities, and practical agent access.
5. **Privacy and security:** account security, password recovery, data minimisation, export, deletion, backups, security updates, and incident response.
6. **Independence:** licence obligations, ability to modify and fork, control of the domain and data, portability, and a credible exit/migration route.
7. **Federation:** ActivityPub compatibility, control over which servers are trusted or blocked, and the ability to operate independently.
8. **Operations and cost:** realistic server requirements, storage growth, email delivery, maintenance workload, backups, monitoring, and sustainable funding.
9. **Long-term maintainability:** project activity, release practices, documentation, contributor community, and the effort required to maintain our own modifications.

## Next steps

- [ ] Review Bonfire and Lemmy on Android, and PieFed only as a pre-release UX reference, without creating accounts or treating external instances as the official Common Signal service.
- [ ] Review Lemmy in the same way as the text-heavy and technical comparison.
- [ ] Compare visual browsing and dense text reading, accessibility, low-bandwidth use, feed controls and content-safety controls across Bonfire, Lemmy and Discourse.
- [ ] Compare the actual moderation and administration tools.
- [ ] Check the licences and the practical implications of customising each candidate.
- [ ] Establish realistic hosting and maintenance costs before any deployment.
- [ ] Identify which Common Signal requirements need custom development.
- [ ] Prepare a written recommendation with risks, costs, and an exit plan.
- [ ] Only then decide whether to adopt, fork, combine, or build components.

## Budget and deployment reality

The current Common Signal website is a static GitHub Pages site. It cannot run a full interactive social-network backend, database, or federation services.

A production social network needs persistent infrastructure and ongoing administration. There is no verified zero-cost production hosting arrangement in place today. Do not start paid trials, enter payment details, or buy hosting without explicit approval and a clear budget.

The initial goal should be a small, secure, testable founding community—not a large public launch. The system should be designed so that it can grow without making migration or independent operation impossible.

Until a technical direction and sustainable operating plan are agreed, keep the current public project website and research options without presenting any external service as the official Common Signal network.

## Sources for further review

- Lemmy project and source: https://github.com/LemmyNet/lemmy
- Lemmy documentation: https://join-lemmy.org/docs/index.html
- Lemmy federation guide: https://join-lemmy.org/docs/administration/federation_getting_started.html
- PieFed features: https://join.piefed.social/features/
- PieFed installation requirements: https://join.piefed.social/docs/installation/
- PieFed developer documentation: https://join.piefed.social/docs/developers/
- Discourse open-source information: https://www.discourse.org/open-source
- Discourse installation: https://github.com/discourse/discourse/blob/main/docs/INSTALL.md
- NodeBB ActivityPub documentation: https://docs.nodebb.org/activitypub/

This document is a preliminary technical assessment, not an independent security audit or authorisation to deploy a candidate.


## Lemmy technical assessment — 1 January 2027

This is a documentation-based first assessment, not a live penetration test, code audit, or deployment test.

### Functional fit

Lemmy's documented core functions are a close match for the first version of The Common Signal:

- Topic-based communities, text/link/image posts, threaded comments, voting, subscriptions and feeds.
- Notifications, email notifications, RSS/Atom feeds and user profiles.
- Community moderators and instance administrators.
- User reports, post/comment removal and restoration, community and site bans, content locking, user/community blocking, and public moderation logs.
- ActivityPub federation with configurable open, block-list, or allow-list policies.
- A mobile-friendly web interface and third-party Android clients listed by the project.

Sources: [Lemmy project feature list](https://github.com/LemmyNet/lemmy), [moderation guide](https://join-lemmy.org/docs/users/04-moderation.html), [federation guide](https://join-lemmy.org/docs/administration/federation_getting_started.html), and [apps directory](https://join-lemmy.org/apps/).

### Important gaps against Common Signal principles

Lemmy is community software, not a democratic constitution or cooperative governance system. Its documented default authority model gives instance administrators broad powers; moderators control individual communities, and moderator/admin ordering matters. The platform's own documentation says there is no single moderation team or universal rules across the federated network: each instance sets its own policy.

The following Common Signal requirements are therefore not supplied as a complete built-in system by Lemmy and would need to be designed, added, or handled through clearly governed external processes:

- One-member-one-vote governance and democratic appointment/removal of platform stewards.
- The proposed 60% front-end / 80% back-end approval process for permanent code changes.
- A member-controlled ownership and legal structure. Software cannot create cooperative ownership by itself.
- An independent, documented appeal process with review separate from the original decision-maker.
- Platform-wide minimum safety rules that remain binding on local communities.
- AI-agent identity and operator disclosures, rate limits, and protections against agents manufacturing voting majorities.
- A transparent process for emergency interventions, retrospective review, and limits on administrator powers.

**Assessment:** Lemmy can provide a useful community engine, but deploying it unchanged would not deliver The Common Signal's democratic governance model. We must not describe a normal Lemmy administrator hierarchy as democratic ownership.

### Installation and operating requirements

The official administration documentation recommends installation using Ansible or Docker. It describes the Lemmy application itself as relatively lightweight (roughly 150 MB RAM for the default Docker installation), but that figure is not a complete production-server estimate. A real deployment also needs the database, image/media service, reverse proxy, persistent storage, backups, email delivery, monitoring, updates and operational headroom.

Official installation and administration guidance: https://join-lemmy.org/docs/administration/administration.html

Federation is a deliberate operational choice. It can be enabled/configured with open federation, a block list, or an allow list. For a cautious founding phase, an allow-list or limited federation policy should be evaluated before opening federation widely. Federation does not remove the need for local moderation and incident response.

### Security and maintenance warning

The official Lemmy release notes include security-focused releases v0.19.21 (26 October 2026) and v0.19.22 (8 December 2026). The v0.19.22 notes describe a severe federation issue that could allow a remote instance to take over local communities, along with other security fixes. The earlier v0.19.21 release also describes severe federation permission fixes.

Sources: [v0.19.21 security release](https://join-lemmy.org/news/2026-10-26_-_Lemmy_Release_v0.19.21_-_Security_Fixes) and [v0.19.22 security release](https://join-lemmy.org/news/2026-12-08_-_Lemmy_Release_v0.19.22_-_More_Security_Fixes).

This does not by itself mean Lemmy is unsuitable. It does mean we must treat prompt patching, release monitoring, restricted federation, tested backups, and a named security-maintenance responsibility as launch requirements. We must install only a currently supported release after checking its release notes and advisories at deployment time; we should not pin an old version based on this review.

### Licensing and independence

The Lemmy repository publishes the GNU Affero General Public License version 3 (AGPL-3.0). This is a strong open-source/copyleft licence and includes source-sharing obligations for modified versions used over a network. Before modifying or combining Lemmy with other components, we should review the licence obligations for the exact code and dependencies with appropriate legal advice.

Source: https://github.com/LemmyNet/lemmy/blob/main/LICENSE

Open-source licensing supports the ability to inspect, modify and self-host software. It does **not** by itself guarantee community ownership of the Common Signal service, its domain, infrastructure, data, or legal entity. Those need separate governance and legal arrangements.

### Recommendation

**Proceed to a controlled comparative evaluation of Bonfire and Lemmy, with Discourse as the mature discussion-focused control and PieFed monitored as a promising but currently pre-release UX candidate. Do not yet adopt any platform as the production foundation.**

The prototype should be private, disposable, contain no real member data, and run only on infrastructure that has been explicitly approved and is genuinely free or otherwise within an agreed budget. It should test the balanced visual-and-text experience, not merely whether the software's default theme looks acceptable. If no suitable no-cost environment is available, perform the evaluation through official demos, documentation and source review instead; do not start a paid trial or enter payment details.

The evaluation should test:
1. Android usability for visual browsing and detailed text reading, including posting, commenting, voting and community discovery.
2. Community moderation, reports, bans, mod logs, and what an appeal workflow would require.
3. Instance administrator powers and whether those powers can be constrained and transparently governed.
4. Registration controls, email verification, password recovery, account deletion and data export.
5. Federation controls and safe operation with federation initially restricted.
6. Backup/restore, upgrades, security patching, resource use and operational effort.
7. What custom code or integrations would be required for democratic voting, appeals, AI-agent disclosures and Common Signal-specific safety rules.

A successful prototype would justify a written adoption proposal and community review. It would not itself authorise public launch.
