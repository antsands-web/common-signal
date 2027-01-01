# Account backend foundation

**Status: starter schema prepared; registration is not live.**

This folder prepares a minimal account-profile database for a possible Supabase-backed implementation. It does not create a Supabase project, enable email delivery, configure authentication, or deploy a backend.

## Why this is not live yet

The Common Signal currently has only static GitHub Pages hosting. A real registration flow needs a separately provisioned backend project and its public project URL/key. Those values must be configured in the website build, while privileged service-role keys must remain server-side and must never be committed to this repository.

No paid service, trial, hosting contract, or payment method should be activated without explicit approval. Before choosing a provider, confirm its current free-tier limits, EU data-region availability, data-processing terms, backup/restore options, export path, and what happens if the free tier is exceeded.

## Database foundation

Apply `migrations/0001_profiles.sql` only to a new, private test project first. It creates a minimal profile table linked to the authentication user's UUID, enforces case-insensitive username uniqueness, and enables row-level security so a signed-in user can read or change only their own profile.

Passwords are not stored in this table. Authentication credentials must be handled by the provider's maintained authentication service.

## Required work before public registration

1. Select and provision a provider/project in an appropriate region.
2. Configure email verification, allowed redirect URLs, password policy, rate limits, abuse protection and recovery.
3. Configure secrets safely; never expose service-role keys in browser code or Git.
4. Implement signup, verification, login, logout, session refresh and recovery.
5. Implement profile creation with server/database validation and test all row-level security policies.
6. Add account deletion, export, retention, backups, incident response and provider exit procedures.
7. Establish and publish the legal data controller, private privacy contact, complete privacy policy and data-processing arrangements.
8. Conduct security and privacy testing before opening registration.

## Current safety rule

Do not enter real credentials into the Common Signal website until the account page explicitly says registration is open and the backend has passed the checks above.
