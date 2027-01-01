# Account System — Initial Build Plan

**Status: Design and interface preview only. No account system is deployed.**

## Goal

Give people their own Common Signal accounts so they can participate in communities, post, comment, vote, manage preferences, and eventually take part in democratic decisions.

## First account experience

The initial registration flow should include:
1. Choose a unique public username.
2. Enter an email address.
3. Set a password with clear strength guidance.
4. Verify the email address.
5. Accept the published terms, privacy notice, and community rules.
6. Sign in and access account recovery.

The service must never store plaintext passwords. Authentication should use a mature, maintained authentication library or provider, secure password hashing, rate limits, secure sessions, and abuse protections. Account recovery must not expose private account data.

## Member profile and controls

Initial profile fields should be minimal:
- Unique username.
- Optional display name and short biography.
- Join date.
- Public posts and comments, subject to privacy and moderation settings.

Members should be able to change their password, manage sessions, update notification and privacy settings, block or mute accounts, export their data, and request account deletion.

## Democratic membership is separate

A login account must not automatically be treated as a verified one-person-one-vote identity. Account creation, community participation, and eligibility for binding governance votes are separate questions. The voting model needs anti-manipulation safeguards and public review before it is used.

## Privacy and data protection — launch blockers

Privacy is a founding requirement. Registration must remain closed until all of the following are completed and reviewed:

- A formal legal data controller is identified and its legal name and contact details are published.
- A private privacy/data-protection contact route is available; privacy requests must not be directed to public GitHub issues.
- A complete privacy policy explains each processing purpose, lawful basis, required data, recipients/processors, storage locations, international transfers, retention periods, user rights, and complaint route.
- A data map and retention/deletion schedule cover accounts, profiles, posts, comments, votes, messages, reports, moderation evidence, backups, and security logs.
- Data minimisation and privacy-protective defaults are implemented, including profile visibility, notification controls, and private-by-default account details.
- Access is role-based and logged where appropriate; private reports and reporter identities are protected.
- Users have workable processes to access, correct, export, and delete their information, subject to lawful exceptions.
- Security measures are tested, including credential protection, encryption in transit, secure sessions, recovery, rate limiting, backup protection, incident response, and vulnerability reporting.
- All third-party providers and AI-agent data access are disclosed and assessed. No personal data is sold and no targeted advertising based on personal profiles is permitted.
- A privacy and security review is completed before each materially new data use or high-risk feature.

The current `privacy.html` is a preliminary notice describing the static website and intended principles. It is not the final service privacy policy and must be replaced or expanded before registration or other member-data processing begins.

## Architecture constraints

The current site is static and hosted on GitHub Pages. It cannot securely create or authenticate accounts on its own. A real account system needs a backend/API, persistent database, email delivery, secret management, security monitoring, backups, and a responsible operator.

No authentication provider, backend platform, or hosting provider has been selected. Do not collect real passwords or personal details in a static HTML form. Do not introduce paid hosting or services without explicit approval and a clear budget.

## Current implementation

- `account.html` is a non-functional interface preview only.
- It deliberately disables inputs and does not collect or transmit information.
- Registration must remain labelled unavailable until a secure backend is deployed and tested.

## Build sequence

1. Review the account screen and agree the minimum fields and privacy defaults.
2. Compare backend/authentication options for security, portability, cost, data location, and lock-in.
3. Publish the architecture proposal and obtain community review.
4. Build and test registration, verification, login, logout, session security, and account recovery.
5. Add profiles and member controls.
6. Complete a documented privacy impact/risk assessment where required, review the final privacy policy, establish the controller and private contact route, and run security and privacy checks before opening registration.
7. Only then connect accounts to communities, posts, comments, moderation, and voting.
