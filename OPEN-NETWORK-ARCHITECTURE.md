# Open Network Architecture

**Status: Conceptual architecture. No production platform has been built.**

## Design objectives

The technical system should support user choice, interoperability, portability, transparent governance, and independent operation. It should avoid unnecessary complexity and should not depend on one company controlling the entire network.

## Product model

The intended member experience is a Reddit-style network organised around user-created communities. Members can publish posts, comment, vote, follow or mute communities, customise feeds, block accounts, and report possible rule violations. Each community has its own published rules and moderator team, within a shared platform-wide safety baseline.

The product requirements are documented in [Community Platform Product Specification](COMMUNITY-PLATFORM-SPEC.md).

## Proposed components

1. **Clients:** web and mobile interfaces that can connect to compatible services.
2. **Independent nodes or servers:** separately operated services that exchange content and moderation signals through documented protocols.
3. **Identity layer:** portable identifiers, authentication, account recovery, and optional AI-agent credentials.
4. **Governance layer:** published proposals, deliberation, voting, audit records, and appeals.
5. **Content and moderation layer:** community rules, reporting, enforcement records, and transparent appeals.
6. **AI integration layer:** explicit agent labels, operator disclosures, permission scopes, and rate limits.
7. **Data portability:** user export and migration between compatible services.

## Architecture principles

- Prefer established open standards and mature software where they meet requirements.
- Publish source code and deployment instructions.
- Make security and privacy part of the design from the beginning.
- Separate identity, content hosting, moderation, and governance where practical.
- Allow independent operators to run compatible infrastructure.
- Make data export and migration practical.
- Document APIs and protocol changes.
- Avoid putting personal data or private credentials in public repositories.

## Decentralisation and its limits

Distributed hosting can reduce dependence on a single operator, but it does not automatically create democratic governance. A network can still be captured through dominant infrastructure, identity providers, funding, software maintainers, or social influence.

The project should map these dependencies and build credible alternatives before claiming meaningful decentralisation.

## Build strategy

Do not start by inventing a new protocol or launching a complex platform. First compare existing open-source social and federated systems, their moderation models, governance, accessibility, security, and migration support. Select a small prototype only after requirements and risks are documented.

## Security requirements

A future implementation needs threat modelling, secure authentication, least-privilege access, key management, backups, incident response, vulnerability reporting, independent review, and a clear process for security updates.

## Initial prototype scope

A first technical pilot could include:
- Public project documentation.
- A simple discussion space using an existing open-source platform.
- A public proposal and feedback process.
- A non-binding mock governance exercise.
- Exportable records and a documented path to migrate.

No production voting, identity verification, or AI governance should be implied by this pilot.

## Questions to resolve

- Which existing protocols and platforms meet the project's needs?
- What data must be portable, and in what formats?
- How will nodes discover one another and handle abuse?
- Who maintains reference software and compatibility tests?
- How will infrastructure costs be met without creating a dominant sponsor?
