# The Common Signal — hosting options and implementation recommendation

**Status: researched comparison and recommended next steps. No provider has been contacted, no account has been created, no server has been ordered, and no charges have been incurred.**

## Executive recommendation

For a small recurring budget and a preference to compare managed and self-managed operation, the recommended order is:

1. **Get written quotes from cooperative/managed operators first**, especially providers already connected to Bonfire or Co-op Cloud. This avoids making the founder responsible for server administration and may align better with Common Signal's independence principles.
2. **Use a self-managed EU VPS only as the cost benchmark and fallback**, not as the default. Bonfire's own guidance asks for about 8 GB RAM or more and expects the operator to manage updates, backups, security and support.
3. **Do not purchase anything until the quote, data-processing terms, ownership/access arrangements, backup/export process and monthly total are understood.**

No exact monthly budget ceiling has been set by the founder. Ask for itemised quotes at two scopes: (a) a private test instance and (b) a modest invite-only founding instance for approximately 100 registered people. Registered members are not the same as simultaneous active users; ask providers to state their sizing assumptions.

## Platform/version caution

Bonfire is a promising candidate, but the product flavour matters:

- **Bonfire Social 1.0** is the stable social-network flavour. The official changelog lists Social 1.0.6 (27 July 2026) and Bonfire 1.1.1 (1 December 2026) as later releases. It provides profiles, feeds, posts, media, search, moderation tools and ActivityPub federation.
- **Bonfire for Communities** adds groups, topics, group-specific membership/rules and decision/event features. The official changelog describes its 1.0 beta as usable in real communities, but says groups do not yet federate between instances. It is not the same as a fully federated Reddit-style subreddit system.
- The current official hosting guide says Social 1.0 is ready and other flavours are alpha/beta. The product page for Communities describes version 1.1 as ready to use. Because the official pages describe release channels differently, obtain written confirmation of the recommended production tag, supported flavour and upgrade path before installation.

For Common Signal, test both Social and Communities against the actual Signals requirement. Do not promise full Reddit-style public federated Signals until that exact workflow has been demonstrated. A viable starting architecture may use Bonfire Social as the stable base and add/validate group/topic features only if their maturity and limitations are acceptable.

## Hosting options compared

### Option A — cooperative/managed hosting (preferred to investigate first)

Bonfire's Cooperative Hosting Network describes a model where partners manage servers, setup and technical support while the community retains control of its Bonfire space. Bonfire says the network is still taking shape, with existing ecosystem partners and additional co-ops/providers being sought. The offer is not a standard fixed-price SaaS plan: tailored work and ongoing support may be scoped individually.

Potential contacts surfaced in current official provider directories:
- **Co-op Cloud** — provider directory and quote process: https://docs.coopcloud.tech/intro/managed/
- **Autonomic Co-op** — listed by Co-op Cloud; contact helo@autonomic.zone.
- **Local-IT** — listed for self-hosting/cooperative hosting; contact info@local-it.org.
- **CoQuest (IT Coop Stuttgart)** — named by Bonfire as part of its cooperative hosting ecosystem; contact hello@coquest.coop.
- **Bonfire team** — for Bonfire-specific hosting/support, contact team@bonfire.cafe or use the official cooperative hosting page: https://bonfirenetworks.org/hosting/

**Advantages**
- Technical setup, updates, backups and support can be included.
- Avoids requiring the founder to maintain Linux, Docker, monitoring and incident response from an Android phone.
- Potentially better alignment with cooperative infrastructure and shared governance.
- A support agreement can define response times, access controls and handover.

**Risks and questions**
- Co-op Cloud says its managed-hosting network is still being worked out; quotes are requested directly from operators. Co-op Cloud itself describes its tooling as beta quality.
- No universal published Bonfire managed-hosting price was found. Costs and availability must be confirmed directly.
- A cooperative label alone does not establish legal ownership or data sovereignty. Confirm who legally operates the server, who can access member data, where backups live, and who holds the domain and administrator credentials.
- Some listed operators may offer general Co-op Cloud hosting rather than a preconfigured Bonfire service. Confirm they can support the exact Bonfire flavour/version.

**Assessment:** best fit if an operator offers Bonfire support at a sustainable price and accepts written requirements for Common Signal control, portability, privacy and exit.

### Option B — self-managed EU VPS (cost-control fallback)

Bonfire's own self-hosting guidance says to plan for a server/VM with around 8 GB RAM or more, SSH access and command-line comfort. The operator is responsible for updates, backups, security, monitoring and member support.

A current market example is Hetzner Cloud CPX32: 4 vCPU, 8 GB RAM and 160 GB NVMe. A current third-party price snapshot showed approximately €30.49/month before VAT at the lowest listed EU location, with IPv4 charged separately. Hetzner's official cloud page confirms the server size class and hourly/monthly billing, but pricing/location availability can change. Treat the amount as a planning estimate, not a quote. Irish VAT, backup storage, email delivery, domain renewal, monitoring and any support labour are additional.

**Advantages**
- More direct control over server, database, backups and configuration.
- Predictable base infrastructure cost.
- Can use an EU data-centre location.
- Bonfire is open source and can be moved to another compatible server.

**Risks**
- The founder becomes responsible for Linux, SSH, Docker/Co-op Cloud, upgrades, security patches, backups, restore tests, monitoring and incident response.
- A low VPS price does not include skilled operations or emergency support.
- One server is a single point of failure unless backups and recovery are properly designed.
- The server provider remains an infrastructure supplier; self-hosting on a corporate VPS is not the same as cooperative ownership of the infrastructure.

**Assessment:** viable only if a technically capable maintainer or contracted operator takes responsibility. Not recommended for the founder to administer alone.

### Option C — Bonfire Mosaic / tailored co-design

Bonfire's Mosaic offering describes a bespoke process: workshops, tailored identity/roles/integrations, hosting and training, then an ongoing support retainer or handover. It is quote-based, not a standard low-cost plan.

**Advantages**
- Could help translate Common Signal's governance and UX requirements into a working Bonfire configuration.
- Training and handover can be included.
- Work produced is described as open source and reusable.

**Risks**
- May exceed a small recurring budget, especially if custom development is needed.
- Requires a scoped quote and clear acceptance criteria.
- Does not remove the need for Common Signal to establish its own legal ownership/governance and privacy responsibilities.

**Assessment:** ask for a discovery conversation and a small, fixed-scope feasibility quote only. Do not commission custom work until a written scope, deliverables, licence, handover and cost ceiling are approved.

## Required quote request

Ask each prospective provider to answer the same questions:

1. Can you install and maintain the current stable Bonfire Social release? Can you also support the Bonfire for Communities flavour, and what are the release maturity/federation limitations?
2. Can you host an invite-only instance for an initial target of about 100 registered accounts? What concurrent-use and storage assumptions are you making?
3. Give itemised setup fee and recurring monthly cost, including VAT, backups, storage, email delivery, monitoring, updates, support, bandwidth and any minimum term.
4. Where are the primary server, database, backups and support systems physically located? Which subprocessors are used?
5. Will you sign an appropriate data-processing agreement and provide a list of subprocessors and transfer safeguards?
6. Who owns and controls the domain, DNS, administrator accounts, database, encryption/secrets and backups? Common Signal must retain the domain and at least two controlled administrator accounts.
7. Can we obtain a complete export of users, profiles, posts, comments, media and configuration in documented formats? What does a full migration/handover cost?
8. What are backup frequency, retention, encryption, off-site location and restore-test commitments? What recovery time and recovery point can you commit to?
9. What are security patch and incident response arrangements? Is there a support contact and response-time commitment?
10. Can federation remain disabled or restricted to an allow-list during the pilot?
11. Can you hand over to another cooperative or self-hosted server without withholding data or credentials?
12. What happens if the cooperative stops trading or the hosting arrangement ends?

Do not provide real member data, passwords, private keys or domain credentials during quote discussions.

## Implementation plan

### Stage 0 — no-cost evaluation (now)
- Inspect Bonfire Social demo and Communities demo using test/public demo content only; do not treat them as the official Common Signal space.
- Test on Android: registration/invite controls, mobile layout, visual and text reading, groups/topics, posting, threaded replies, media, reporting, blocking, moderation and admin settings.
- Verify whether Signals can be represented cleanly as groups/topics, and document missing subreddit-like features.
- Send the same quote request to cooperative providers only after the founder approves contacting them. No accounts or purchases are needed for this stage.

### Stage 1 — choose a hosting route
- Compare at least two written managed/cooperative quotes with the self-managed VPS estimate.
- Check EU/EEA data location, DPA, subprocessors, backups, export, support, security and exit rights.
- Confirm the exact Bonfire release/flavour and stable upgrade path.
- Record the full first-year cost, not just the headline server price.
- Present the comparison for an explicit approval before provisioning.

### Stage 2 — private deployment
Only after explicit approval:
- Register the provider account in the Common Signal project's controlled ownership, not a contractor's personal account.
- Keep the domain and DNS in the project's control.
- Deploy a private test instance with federation off and public registration disabled.
- Use synthetic accounts and content only.
- Configure HTTPS, mail, rate limits, secure admin access, backups and monitoring.
- Verify restoration and full export before inviting any real users.

### Stage 3 — safety, privacy and founding setup
Before real registration:
- Establish the legal data controller and private privacy/security contact.
- Complete the service-specific privacy notice, data map, retention rules, DPA review and user-rights process.
- Configure terms, community rules, reporting, moderation, appeals, account deletion/export and incident response.
- Set up at least two trusted administrators, least-privilege roles and a documented emergency access procedure.
- Keep federation restricted until moderation and abuse handling are ready.

### Stage 4 — invite-only pilot
- Invite a small first cohort, then expand toward approximately 100.
- Collect only necessary data.
- Test Android, accessibility, low-bandwidth use, account recovery, moderation, support workload, storage and actual costs.
- Publish known limitations and a contact route.
- Pause new invitations if security, privacy or moderation capacity is inadequate.

### Stage 5 — wider registration
Open public registration only after a recorded go/no-go review by the founding group, with tested backups/restoration, security review, working privacy rights, staffed moderation/appeals, sustainable funding and a provider exit plan.

## Current decision and approval boundary

**Recommended next action:** prepare the provider enquiry and test matrix; no hosting account or payment is needed to do that.

**Not authorised:** contacting providers on the founder's behalf, signing contracts, creating accounts, ordering a server, entering payment details, changing domain DNS, or incurring any charge. Obtain explicit approval for each such step.

## Research references

- Bonfire hosting guide: https://docs.bonfirenetworks.org/deploy.html
- Bonfire cooperative hosting: https://bonfirenetworks.org/hosting/
- Bonfire start routes: https://bonfirenetworks.org/start/
- Bonfire Social app/release: https://bonfirenetworks.org/app/social/
- Bonfire for Communities: https://bonfirenetworks.org/app/community/
- Bonfire changelog: https://bonfirenetworks.org/docs/changelog/
- Bonfire Mosaic: https://bonfirenetworks.org/mosaic/
- Co-op Cloud managed hosting/providers: https://docs.coopcloud.tech/intro/managed/
- Hetzner EU Cloud: https://www.hetzner.com/european-cloud/

Provider features, releases and prices can change. Reconfirm in writing before any commitment.
