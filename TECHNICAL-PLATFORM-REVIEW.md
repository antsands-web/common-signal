# Technical Platform Review — Reddit-Style Community Network

**Status:** Preliminary research only. **No technical platform has been selected or approved.**

## Product direction agreed so far

The Common Signal should offer a familiar Reddit-like experience: communities, posts, threaded comments, voting, user-controlled feeds, moderators, reporting, and appeals.

This is agreement about the kind of product experience—not agreement to use Reddit's software, Lemmy, or any other particular technology. Reddit is a useful product reference, not a technical decision or a model for ownership and governance.

The Common Signal is intended to develop its own identity and let its users shape its future. Any technical foundation must support that aim rather than determine the project's governance or long-term direction.

## Candidates for research

The following projects have been identified for comparison. Their inclusion is not an endorsement or a commitment.

### Lemmy
- Project: https://join-lemmy.org/
- Source: https://github.com/LemmyNet/lemmy
- Documentation: https://join-lemmy.org/docs/

A federated, open-source community and link-discussion platform with Reddit-like communities, posts, comments, voting, and moderation.

### PieFed
- Project: https://join.piefed.social/
- Features: https://join.piefed.social/features/
- Roadmap: https://join.piefed.social/roadmap/

A federated, open-source Reddit-style platform. Its maturity and operational readiness need to be checked before any decision.

### Discourse
- Project: https://www.discourse.org/
- Open source: https://www.discourse.org/open-source
- Installation: https://github.com/discourse/discourse/blob/main/docs/INSTALL.md

A mature open-source discussion platform with categories, topics, trust levels, flags, and moderation review workflows. Its experience is more forum-oriented than Reddit.

### NodeBB
- Project: https://nodebb.org/
- ActivityPub documentation: https://docs.nodebb.org/activitypub/

A flexible open-source forum platform with ActivityPub support documented for version 4 and later. Its core experience is more forum-oriented.

## What must be compared

Any technical decision should assess:
- Android/mobile usability and accessibility.
- Communities, posts, comments, voting, and feed controls.
- Moderation, reporting, transparent logs, and appeals.
- Privacy, security, account recovery, and data retention.
- Open-source licence, ability to modify, and ability to migrate away.
- Federation and interoperability, if wanted.
- Hosting cost, backups, maintenance, and who would operate it.
- Whether the software can support The Common Signal's proposed democratic code-approval rules.
- Whether adapting existing software or building our own is the better long-term route.

## No decision has been made

The previous draft of this review described Lemmy as a provisional preferred foundation and proposed testing it first. That went beyond the user's stated agreement. The user has agreed that Reddit is a good starting point for the product experience; they have **not** agreed to Lemmy or any other technical platform.

Accordingly:
- No platform is selected.
- No public instance is an official Common Signal service.
- No deployment, fork, or technical commitment is authorised by this review.
- A platform choice should be made only after the options and trade-offs are presented for community discussion and approval.

## Budget and deployment reality

The current Common Signal website is a static GitHub Pages site. It cannot run a full interactive social-network backend, database, or federation services.

A production social network needs persistent infrastructure and ongoing administration. There is no verified zero-cost production hosting arrangement in place today. Do not start paid trials, enter payment details, or buy hosting without explicit approval and a clear budget.

Until a technical direction and sustainable operating plan are agreed, keep the current public project website and research options without presenting any external service as the official Common Signal network.

## Sources for further review

- Lemmy: https://github.com/LemmyNet/lemmy
- Lemmy documentation: https://join-lemmy.org/docs/index.html
- PieFed features: https://join.piefed.social/features/
- PieFed roadmap: https://join.piefed.social/roadmap/
- Discourse open-source information: https://www.discourse.org/open-source
- Discourse installation: https://github.com/discourse/discourse/blob/main/docs/INSTALL.md
- NodeBB ActivityPub documentation: https://docs.nodebb.org/activitypub/

This document is preliminary research, not an independent security audit or a recommendation to deploy any candidate.
