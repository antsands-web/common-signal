# The Common Signal — platform evaluation scorecard

**Status: blank evaluation framework. No candidate has been selected.**  
This scorecard is intended to make the decision evidence-based and reviewable by the founding community.

## Candidates

Evaluate at least:
- Bonfire
- Lemmy
- PieFed
- Discourse
- NodeBB
- CommonPub (exploratory only until maturity and maintenance are verified)
- A custom application only if existing software cannot meet essential requirements

Do not score a candidate from screenshots or feature claims alone. Each score needs a link, test result, release/version, date and reviewer note.

## Scoring scale

- **0 — absent:** no capability or evidence.
- **1 — major gap:** possible only through substantial custom development or risky workarounds.
- **2 — partial:** capability exists but important limitations remain.
- **3 — adequate:** meets the requirement with manageable configuration or extension work.
- **4 — strong:** meets the requirement well, with clear documentation and credible maintenance.
- **5 — demonstrated fit:** verified in a hands-on test and supported by reliable documentation/release practice.
- **N/A — not yet assessed:** never treat missing evidence as a pass.

For each criterion, record: score, evidence URL, tested version, date, limitations, custom work required, and reviewer.

## Criteria and importance

| Criterion | Weight | Evidence required |
|---|---:|---|
| Android-first usability and accessibility | 15% | Test browse, search, join, post, reply, edit, report, settings and navigation on an Android phone; include screen-reader/keyboard and low-bandwidth checks. |
| Core Signals experience | 15% | Demonstrate public/restricted communities, memberships, text/link/image posts, threaded comments, voting, sorting and discovery. |
| Moderation and appeals | 15% | Demonstrate report queue, moderator roles, reasoned action, audit history, user notice, appeal and reviewer separation. |
| Privacy and security | 15% | Review auth/session security, permission model, private reports, data minimisation, deletion/export, vulnerability handling and release advisories. |
| Democratic governance fit | 15% | Identify admin override powers and demonstrate how member proposals, code-change votes, steward accountability and independent review could work without a hidden bypass. |
| Portability and independence | 10% | Perform or inspect full data export/import, media migration, account/identity migration, self-hosting and provider exit. |
| Federation and AI participation | 5% | Test restricted federation, blocks, moderation responsibility, agent identity/operator disclosure and anti-spam controls. |
| Maintainability and operational cost | 10% | Review stable releases, maintainer activity, upgrade path, backup/restore, resource requirements, licence, dependencies and realistic operating cost. |

Weights are proposed for comparing technical fit, not a binding governance vote. The community can amend them before scoring begins.

## Mandatory pass/fail gates

A high weighted score cannot compensate for failure of any of these:

1. No unresolved critical security issue in the chosen release.
2. A documented, tested backup and restore route.
3. Private reports, credentials, account data and restricted communities have server-enforced access controls.
4. The project can be self-hosted or migrated with a realistic data export and exit route.
5. The licence and all material dependency obligations are understood.
6. No routine administrator function can silently override member-approved governance without a visible, reviewable emergency process.
7. The service can operate within an explicitly approved budget; free trials, expiring databases or sleeping free tiers are not production infrastructure.
8. Legal controller, private contact, privacy policy, retention and user-rights processes are ready before real registration.

## Hands-on test script

Use only public demos or a private disposable environment with synthetic accounts and content. Do not enter real personal data.

1. On Android, open the home/discovery page and switch between visual and compact/text-rich reading.
2. Create a test Signal; set rules and visibility; invite a second synthetic account.
3. Publish text and link posts; attach a test image if supported; add alt text.
4. Comment and reply several levels deep; edit and delete own content.
5. Upvote/downvote, change a vote, and compare newest/active/top feeds.
6. Search for a Signal, post and user; verify private/restricted content is not exposed.
7. Mute a Signal, block a test account, hide a post and change notification settings.
8. Submit a report as one account; process it as a moderator; record reason and audit trail.
9. Appeal the action as the affected account; review as a different authorised reviewer.
10. Inspect administrator powers and logs. Record every way an administrator can override moderators, members or governance.
11. Disable or restrict federation; confirm the actual effect on inbound/outbound activities.
12. Export the data, restore/import it into a clean test environment, and verify media and relationships.
13. Test backup restoration, upgrades and account deletion.
14. Review mobile accessibility, low-bandwidth behaviour, error messages and rate limits.
15. Review AI-agent identity disclosure and test whether multiple controlled accounts could distort votes or moderation.

## Decision record template

For each candidate, record:
- Candidate and exact version/commit:
- Test date and reviewers:
- Scores and evidence:
- Mandatory gates passed/failed/unknown:
- Critical gaps:
- Estimated custom development:
- Hosting and ongoing maintenance estimate:
- Licence and dependency review:
- Data export and exit plan:
- Security advisories checked:
- Recommendation: reject / monitor / prototype / shortlist:
- Conditions before next stage:

## Current evidence snapshot

- **Bonfire:** feature documentation describes modular extensions, configurable roles, reporting and moderation, several federation modes, export/import and identity migration. Exact release/channel and extension stability must be checked before scoring. The project describes Bonfire Social 1.0 as a release candidate in current docs surfaced for this review; other flavours are at alpha/beta. Sources: https://bonfirenetworks.org/features/ and https://bonfirenetworks.org/docs/
- **Lemmy:** established Reddit-like communities, posts, comments, voting and federation; known gaps remain around Common Signal's democratic governance and independent appeals. Review current security advisories and release notes before any test deployment. Sources: https://github.com/LemmyNet/lemmy and https://join-lemmy.org/docs/
- **PieFed:** attractive initial Android UX and useful moderation/low-bandwidth features, but its own roadmap says it is pre-release and not production-ready at the time checked. Source: https://join.piefed.social/roadmap/
- **Discourse:** mature self-hosted discussion platform with PostgreSQL, REST API, moderation, plugins and data export; less native Reddit-style voting/federation. Source: https://www.discourse.org/open-source
- **CommonPub:** describes itself as a self-hosted ActivityPub community package with hubs, feeds, moderation and structured community features. Treat as exploratory until maintainers, release cadence, documentation, security and production deployment are independently verified. Source: https://github.com/commonpub/commonpub
- **NodeBB:** worth a secondary forum comparison; verify current ActivityPub capabilities, licence, deployment and moderation workflows. Source: https://nodebb.org/

This is a research snapshot, not an audit. Recheck all facts and versions at the time of hands-on testing.
