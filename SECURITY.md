# Security policy — Shift180

## Reporting a vulnerability

Please do **not** open a public issue for a security problem.

Use GitHub's private vulnerability reporting:

1. Go to https://github.com/ENFLESHHQ/Shift180/security/advisories/new
2. Describe the issue, the steps to reproduce it and the impact.
3. Do not include real user data, passwords or tokens.

You will get an acknowledgement as soon as possible. Once the fix is released,
the advisory is published and credit is given unless you prefer to stay
anonymous.

## Scope

In scope:

- the web app at `https://shift180.pages.dev`,
- the Supabase project behind it (database, RLS policies, storage, Edge Functions),
- the source code in this repository.

Out of scope:

- denial-of-service / volumetric attacks,
- spam or social engineering,
- vulnerabilities in third-party services (report them upstream),
- findings that require a compromised device or browser extension.

## What is already in place

- Row Level Security on every table, with owner-only access to profiles,
  progress and avatars.
- A private `avatars` bucket, scoped to the user's own folder.
- No secret key in the client bundle: only the Supabase publishable key is used.
- A public contact form protected by an origin allow-list, a honeypot and a
  server-side quota. Reports are emailed, never stored.
- Security headers (CSP, frame protection, referrer policy) served by
  Cloudflare Pages.

## Secrets

If you believe a secret was exposed, report it privately with the location and
the approximate date. Do not paste the secret itself in an issue.
