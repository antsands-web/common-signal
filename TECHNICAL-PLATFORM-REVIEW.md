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

## Candidate assessment — first pass

### 1. Lemmy — first candidate to investigate

- Project: https://join-lemmy.org/
- Source: https://github.com/LemmyNet/lemmy
- Documentation: https://join-lemmy.org/docs/

Lemmy is the strongest first candidate to investigate because its core experience closely matches the required communities, posts, threaded comments, voting and moderation, while federation is already part of its architecture. Its project describes the software as open source under the AGPL licence and self-hostable. The project also lists mobile apps for Android and other platforms.

**This is a research priority, not a platform selection.** We still need to test whether its administration, user experience, moderation, governance customisation, and operating requirements are suitable.

### 2. PieFed — principal alternative

- Project: https://join.piefed.social/
- Features: https://join.piefed.social/features/
- Installation: https://join.piefed.social/docs/installation/
- Developer documentation: https://join.piefed.social/docs/developers/

PieFed is another federated, open-source Reddit-style platform and should be compared directly with Lemmy. Its published installation guide currently specifies a minimum of 2 CPU cores, 4 GB RAM and 40 GB storage, and suggests doubling CPU and RAM for a server with more than 10 people. Those are the project's published guidance, not an independent benchmark.

### 3. Discourse — specialist alternative

- Project: https://www.discourse.org/
- Open source: https://www.discourse.org/open-source
- Installation: https://github.com/discourse/discourse/blob/main/docs/INSTALL.md

Discourse is a mature open-source discussion platform with established moderation and trust features. Its core experience is more traditional forum-oriented than Reddit, so it is less aligned with the intended primary interface.

### 4. NodeBB — specialist alternative

- Project: https://nodebb.org/
- ActivityPub documentation: https://docs.nodebb.org/activitypub/

NodeBB is flexible open-source forum software with ActivityPub support documented for version 4 and later. Its core experience is more forum-oriented, so it is a secondary candidate.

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

- [ ] Review Lemmy's live interface on an Android phone, without creating an account or treating an external instance as the official Common Signal service.
- [ ] Review PieFed in the same way.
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
