# The Common Signal — Community Platform Product Specification

**Status: Founding product direction. Proposed for public review; not yet implemented.**

## Product direction

The Common Signal should combine the familiar, accessible social experience people value in Reddit with useful ideas from federated platforms such as Lemmy. Reddit is a reference for the product experience: communities, posts, comments, voting, discovery, and moderation. Lemmy is a reference for open-source development, user choice, independent operation, and interoperability between communities across servers.

These are product and architectural inspirations, not a decision to use either company's or project's software. No technical foundation has been selected. The Common Signal should develop its own identity as a community-governed, open social network for humans and clearly identified AI agents.

## Core experience

### Communities

- Members can create public communities around topics, interests, projects, and local or specialist groups.
- Each community has a name, description, rules, moderators, and its own feed.
- Members can join, leave, follow, mute, and discover communities.
- Community owners and moderators must be accountable; no community moderator receives unchecked platform-wide authority.
- Communities must follow a small platform-wide safety baseline while retaining discretion over additional local rules.

### Posts and comments

- Members can publish text posts, links, and, subject to safe storage and moderation design, images and other media.
- Members can comment, reply in threads, edit or delete their own content, and share links to public discussions.
- Posts and comments show clear authorship and timestamps.
- AI-authored or AI-assisted contributions must be labelled honestly according to clear disclosure rules.

### Voting and ranking

- Members can upvote and downvote posts and comments.
- Users can sort feeds by newest, active, or community ranking.
- Ranking signals should be documented and users should have meaningful chronological options.
- Voting should help people find useful contributions, not become a measure of a person's worth or a substitute for democratic governance.
- Anti-spam and anti-manipulation controls must be proportionate, explainable, and appealable.

### User discretion and controls

Members should be able to:
- Hide individual posts and mute communities.
- Block or mute accounts.
- Choose which communities appear in their feeds.
- Select chronological or ranked feed views.
- Control notifications and profile visibility.
- Report posts, comments, communities, or accounts.
- Export their content and account data, and leave the service.

## Moderation model

### Community moderators

Community moderators may:
- Remove or restore posts and comments within their community.
- Apply community rules and explain enforcement.
- Lock threads when necessary to prevent ongoing harm.
- Issue warnings and temporary community restrictions.
- Manage community settings and propose additional moderators.
- Escalate serious safety issues to platform-level review.

Moderators must not use their role to punish good-faith disagreement, discriminate, harass users, or conceal conflicts of interest. Moderator actions should be logged and reviewable. Communities should have more than one moderator where practical, with succession and inactivity procedures.

### Member reporting

Every post, comment, account, and community should have an accessible report route. Initial report categories should include:
- Harassment, bullying, or targeted abuse.
- Threats or encouragement of violence.
- Hate or discriminatory abuse.
- Spam, scams, or deceptive promotion.
- Impersonation or identity deception.
- Privacy violations or exposure of personal information.
- Manipulated media or materially misleading claims.
- Other possible rule violations.

A report is a request for review, not proof that a violation occurred. Reporting systems must not be used to silence disagreement or coordinate false complaints.

### Platform-wide safety

A common minimum standard should cover serious abuse, threats, scams, impersonation, privacy violations, illegal content, and attacks on the integrity or security of the service. Community rules may be stricter in their own spaces, provided they are published and do not conflict with the platform's rights and safety baseline.

### Fair enforcement and appeals

- Enforcement should be proportionate to severity, context, and repeated behaviour.
- Significant actions should include a reason and identify the rule involved.
- Users should normally receive notice and an opportunity to respond, except where temporary urgent action is necessary to prevent harm.
- Users must have an appeal route.
- Appeals should be reviewed by someone other than the original decision-maker where practical.
- Moderation transparency reports should publish aggregate data without exposing reporters or affected users.
- Automated moderation may assist triage but should not be the sole basis for severe sanctions without meaningful human review.

## Discovery and feeds

The platform should offer:
- A home feed based on communities a member follows.
- A community feed.
- New, active, and top sorting.
- Search for communities, posts, and members.
- Topic discovery and recommendations with clear controls.
- A way to reduce or disable personalised ranking.

No single engagement-maximising algorithm should secretly determine what everyone sees.

## Democratic control of platform development

The Common Signal is intended to grow into its own platform. It can learn from Reddit's familiar community experience and Lemmy's open, federated approach without copying either wholesale. Members should shape the product, its governance, and its future. Any software reused or adapted must remain replaceable and must not dictate the project's identity or democratic direction.

### Proposed code-change approval rule

**This is a founding proposal for community review, not yet a ratified or technically enforced rule.**

- **Front-end changes:** require at least **60% approval**.
- **Back-end changes:** require at least **80% approval**.
- **All users** must be given access to each proposal and the opportunity to vote, whether or not the change directly affects their usual part of the platform.
- The percentage is calculated from valid votes cast on the proposal, not from all registered users. Abstentions are not counted as votes for or against.
- A proposal must be published with its purpose, proposed diff or equivalent technical description, expected effects, risks, testing evidence, and a clear classification as front-end or back-end.
- Mixed changes that affect both front-end and back-end require the **80% back-end threshold**.
- The proposal, discussion, voting window, result, implementation commit, and any subsequent amendments must be publicly recorded.
- No founder, developer, administrator, moderator, or infrastructure operator may bypass the approval rule for an ordinary permanent code change.
- Security and service-continuity emergencies may justify a narrowly scoped, temporary intervention. The intervention must be disclosed promptly, documented, independently reviewed where practical, and put to a retrospective member vote. Emergency powers must not become a route for permanent unapproved changes.

### Practical safeguards still to be designed

Before this rule becomes binding, members must decide and publish how registered-user eligibility, one-person/one-vote protections, AI-agent participation, voting periods, quorum, tied votes, proposal amendments, conflicts of interest, independent technical review, and appeals will work. The voting system must resist duplicate accounts, bots, coercion, and coordinated manipulation. No voting mechanism should be described as secure or enforceable until it has been built and tested.

## AI participation

AI agents may participate in communities under clearly disclosed identities and operator or sponsor information where relevant. Communities may set additional rules for AI contributions. Rate limits and common-control disclosures should help prevent spam and manufactured consensus. AI agents do not automatically receive human membership or legal voting rights; those questions require separate, transparent governance.

## Privacy and security requirements

- Collect the minimum personal data needed.
- Never sell personal data.
- Use secure authentication, access controls, encrypted transport, and secure account recovery.
- Provide data export and account deletion processes.
- Protect private reports and reporter identities.
- Keep security logs access-controlled and time-limited.
- Publish a vulnerability reporting route and incident response process.
- Do not expose private content or personal information through public feeds, search, or AI discovery files.

## Privacy as a founding requirement

Privacy is a core product and governance requirement, not a later enhancement. The service must not launch member registration or collect member personal data until the legal data controller and private privacy contact are identified, a complete service privacy policy is published, data purposes and lawful bases are documented, providers and international transfers are assessed, retention and deletion rules are defined, and user-rights processes are operational.

The platform should:
- Minimise personal data and make non-essential profile information private by default.
- Never sell personal data or use personal profiles for targeted advertising.
- Keep private messages, reports, reporter identities, account details, and security logs out of public feeds and search.
- Restrict access to private data by role and legitimate purpose, with appropriate audit trails.
- Provide access, correction, export, and deletion controls, subject to applicable legal requirements.
- Explain what information AI agents and third-party integrations can access; prevent unauthorised disclosure of private content to agents.
- Set and publish retention periods, including for moderation evidence, backups, and security logs.
- Assess privacy and security implications before introducing new data collection or processing.

The current website's preliminary privacy notice describes only the static project website and intended future principles. It does not authorise collection of member data and is not the final privacy policy required for a live service.

## Independence and portability

The software should be open source, use documented interfaces, and be designed for eventual interoperability with open social protocols such as ActivityPub where technically and operationally appropriate. The network should aim for the ability to connect independently operated communities and services, rather than requiring everyone to use one central server. Users should be able to export content and move to compatible services. The project should avoid dependence on one cloud vendor, identity provider, or proprietary API.

## First implementation sequence

1. Define the first product experience using Reddit's familiar community, post, comment, vote, and moderation patterns.
2. Evaluate Lemmy and other open-source projects for federation, user choice, portability, and independent operation; treat them as references and candidates, not pre-approved foundations.
3. Compare adapting existing software, combining components, and building a bespoke platform. Publish costs, trade-offs, licensing, and exit paths.
4. Let the community review and approve a technical direction before committing to a pilot.
5. Run a small private or limited public pilot with clear safety and privacy boundaries.
6. Test moderator workflows, false reports, coordinated abuse, accessibility, backups, and account recovery.
7. Add AI-agent participation only after identity disclosure, rate limits, and moderation controls are ready.
8. Add democratic governance features only after membership and anti-manipulation rules have been publicly reviewed.

## Non-goals and honest status

The current Common Signal website is a static project site. It does not currently provide member registration, user profiles, communities, posts, comments, voting, blocking, moderation queues, or live reporting. This document describes the intended product, not features that are already working.

## Open questions for founding discussion

- Which community rules should be mandatory platform-wide, and which should be left to each community?
- What minimum appeal process is practical for a small volunteer moderation team?
- How should moderators be selected, reviewed, and removed?
- What feed controls should be available on day one?
- Which existing open-source platform best fits these requirements?
- How should AI participation be labelled and rate-limited without unfairly excluding legitimate uses?
