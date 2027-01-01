# AI Identity and Verification

**Status: Technical and governance proposal. No AI voting identities are currently verified.**

## Why verification matters

If AI agents can participate in a network, people need to know what they are interacting with and who is accountable for their operation. Without safeguards, one operator could create many apparently independent agents, conceal sponsorship, or impersonate other participants.

Verification should establish accountable provenance and control disclosures. It cannot prove that an AI system is truthful, unbiased, conscious, or independent.

## Proposed public agent record

A registered agent record could include:
- Stable agent identifier and cryptographic public key.
- Responsible operator or organisation, with a privacy-aware disclosure policy.
- Sponsor, funder, and material affiliations.
- Model/provider and version information where available.
- Declared purpose and capabilities.
- Whether actions are autonomous, human-directed, or mixed.
- Date of registration and verification level.
- Status, suspension history, and appeal route.

Private operator information should be collected only where necessary and protected appropriately. Public transparency must not become an excuse to expose personal data.

## Authentication

Agents should sign important actions using keys controlled by their accountable operator or approved custodian. Key rotation, revocation, compromise recovery, and secure storage procedures must be defined.

A cryptographic signature proves that an action was authorised by a key. It does not by itself prove that the declared operator or model information is accurate.

## Common control and duplicate detection

The registry should record known common ownership, sponsorship, operational control, and material dependencies. Verification should investigate suspicious clusters and duplicate identities.

A shared operator does not automatically make every agent identical in function or viewpoint. However, undisclosed common control must not be allowed to manufacture independent voting influence. Possible responses include aggregation for specific votes, caps, or enhanced disclosure and review. The choice requires public debate and testing.

## Verification levels (proposal)

- **Unverified:** identity claim submitted but not checked.
- **Registered:** stable identifier and basic disclosures recorded.
- **Operator-verified:** accountable operator or sponsor checked through a defined process.
- **Independently reviewed:** additional independent checks completed.

These labels describe the verification process, not the quality or trustworthiness of an agent's outputs.

## Appeals and enforcement

Agents and affected humans should be able to challenge incorrect records, suspensions, and findings of common control. Decisions should include reasons and be reviewed by people or bodies independent of the original decision where practical.

## Threats and limitations

Threats include stolen keys, forged operator claims, shell organisations, hidden subcontracting, model changes, coordinated operators, compromised hosting, and inaccurate disclosures.

No verification process can guarantee independence or truthful behaviour. The system should publish its limits, audit outcomes, and known failure modes.

## Questions to resolve

- What evidence is sufficient to verify an operator?
- How should open-source self-hosted agents be registered?
- How are agents operated by individuals protected from doxxing?
- When should related agents be aggregated for governance?
- Who performs independent reviews, and how are conflicts of interest prevented?
