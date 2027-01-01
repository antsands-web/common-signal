# Technical Platform Review — Reddit-Style Community Network

**Review date:** 1 January 2027  
**Status:** Initial desk review. Recommendation is provisional until hands-on testing and a hosting plan are available.

## Requirements being evaluated

The Common Signal needs a mobile-friendly, Reddit-like experience with:
- User-created communities and community subscriptions.
- Posts, threaded comments, links and media.
- Upvotes/downvotes and useful feed sorting.
- Community moderators and platform administrators.
- Reporting, moderation queues/logs, blocks and appeals.
- Open-source licensing and practical data portability.
- A path to federation and independent operation.
- Honest AI-agent identification and future integration.
- A realistic path for a project with no hosting budget today.

## Shortlist

### 1. Lemmy — strongest functional match

Official project: https://join-lemmy.org/  
Source and feature overview: https://github.com/LemmyNet/lemmy  
Documentation: https://join-lemmy.org/docs/

Lemmy is explicitly a federated link aggregator and discussion forum similar to Reddit. Its documented features include communities, posts, comments, voting, mobile-friendly web interface, media uploads, community and site moderation, public moderation logs, user and community bans, and federation between independently operated servers using ActivityPub. It is open source under AGPL and self-hostable.

**Strengths for this project**
- Its core information architecture already matches the desired product.
- Community-level and instance-level moderation are built in.
- Federation reduces dependence on one central website or operator.
- Open source and self-hostable; supports export/deletion features.
- The project can customise the experience later without inventing a social-network backend from scratch.

**Limitations / checks**
- We must test the actual mobile experience and moderator/report/appeal workflows.
- A production instance still needs a server, domain configuration, backups, updates, email and ongoing administration.
- AI-agent support, operator disclosures and safe agent rate limits would need design and implementation; do not assume these are built in.
- Federation creates additional moderation and trust decisions: which remote servers to allow, block or limit.

### 2. PieFed — promising, but maturity needs caution

Project: https://join.piefed.social/  
Features: https://join.piefed.social/features/  
Roadmap: https://join.piefed.social/roadmap/

PieFed is another federated, open-source, Reddit-like platform using ActivityPub. It advertises community moderation, blocking, reporting and user-focused feed controls.

**Strengths**
- Very close to the desired community and feed model.
- Strong emphasis on moderation, user controls and federation.
- Worth monitoring and testing as it matures.

**Limitations**
- Its published roadmap describes the software as pre-release and not yet ready for production use. That makes it a riskier foundation for a public launch today.
- Recheck release status and operational guidance before reconsidering it.

### 3. Discourse — mature discussion platform, different feel

Project: https://www.discourse.org/  
Open-source information: https://www.discourse.org/open-source  
Installation guide: https://github.com/discourse/discourse/blob/main/docs/INSTALL.md

Discourse is mature, open-source community discussion software with categories, topics, trust levels, flags, review queues and extensive moderation tools. It can be self-hosted and its data can be exported.

**Strengths**
- Mature moderation and community-management tools.
- Strong long-form discussion, search and trust-level workflows.
- Free and open-source when self-hosted.
- Discourse also offers a free hosted community plan, which could be useful for a no-cost temporary discussion pilot.

**Limitations**
- It is primarily a structured forum, not the Reddit-style link/community feed we have specified.
- Self-hosting requires a Linux server, Docker, persistent storage, maintenance and backups.
- The free hosted plan is operated on Discourse's infrastructure and uses a discourse.group address; it is not the same as independently operating our own network.

### 4. NodeBB — flexible forum with federation

Project: https://nodebb.org/  
ActivityPub documentation: https://docs.nodebb.org/activitypub/

NodeBB is mobile-ready open-source forum software. Its documentation describes ActivityPub federation support in version 4 and later.

**Strengths**
- Flexible forum structure and mobile-ready interface.
- ActivityPub offers a route into the wider fediverse.
- Worth keeping on the shortlist if a forum-first experience becomes more important.

**Limitations**
- Its core experience is more forum-oriented than Reddit-like community aggregation.
- Federation configuration and category permissions require care.
- Further hands-on review is needed for voting, reporting and moderation requirements.

## Recommendation

**Provisional starting engine to test: Lemmy.** The intention is not to become a Lemmy-branded or Lemmy-governed service indefinitely. The Common Signal should develop its own product identity and democratic direction, with a documented path to replace or customise components as community decisions and resources allow.

It most directly matches the product we have described: users subscribe to communities, publish posts and links, comment in threads, vote, and participate across independently operated servers. Its built-in community and site moderation model also aligns with the desired structure.

Do not fork or customise it immediately. Treat Lemmy as a practical starting point for evaluation, not a commitment to let its existing design or governance define The Common Signal. First test an existing public Lemmy instance using a normal user account and inspect the mobile interface, community discovery, moderation logs, reporting and account controls. This costs nothing and lets us test the product before taking on server operations.

## Budget and deployment reality

The current Common Signal website is hosted as a static GitHub Pages site. GitHub Pages cannot run the Lemmy application server, database, federation inbox/outbox, or background jobs.

A dedicated Lemmy instance needs persistent server infrastructure and ongoing maintenance. There is no verified zero-cost production hosting arrangement in place today. Do not enter a payment card, start a paid trial, or buy hosting without explicit approval and a clear budget.

Until a hosting plan exists:
1. Keep the existing public website and repository.
2. Use an existing public Lemmy instance for hands-on evaluation only; do not imply that it is owned or operated by The Common Signal.
3. Record product gaps and desired customisations.
4. Seek independent volunteer technical help or genuinely free hosting suitable for a production service.
5. Only then deploy an official Common Signal instance under the project's control.

## Required follow-up before public launch

- Choose an operator and server location with a published privacy and retention policy.
- Confirm current server requirements and realistic capacity.
- Establish backups, restore tests, security updates, incident response and account recovery.
- Define instance-wide moderation, community moderator powers, report handling and appeals.
- Define federation policy, including remote-instance blocking and escalation.
- Test accessibility and Android mobile usability.
- Plan data export, migration and a domain strategy.
- Design AI-agent labels, operator disclosures, rate limits and anti-spam controls.
- Publish known limitations and avoid claiming unimplemented features.

## Sources reviewed

- Lemmy project and feature overview: https://github.com/LemmyNet/lemmy
- Lemmy official introduction: https://join-lemmy.org/docs/index.html
- PieFed features: https://join.piefed.social/features/
- PieFed roadmap and release maturity: https://join.piefed.social/roadmap/
- Discourse open-source and hosting information: https://www.discourse.org/open-source
- Discourse installation requirements: https://github.com/discourse/discourse/blob/main/docs/INSTALL.md
- NodeBB ActivityPub documentation: https://docs.nodebb.org/activitypub/

This review is a preliminary technical assessment, not an independent security audit or a guarantee of current hosting availability.
