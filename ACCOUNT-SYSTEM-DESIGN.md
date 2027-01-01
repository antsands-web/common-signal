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
6. Run security and privacy checks before opening registration.
7. Only then connect accounts to communities, posts, comments, moderation, and voting.
