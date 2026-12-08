# shiphound-demo

A small Supabase-style app used to demo [shiphound](https://github.com/OMAR424242/shiphound), a static scanner for Supabase misconfigurations and hallucinated or brand-new npm/PyPI packages.

- `main` is clean, so the shiphound check is green.
- [Pull request #1](https://github.com/OMAR424242/shiphound-demo/pull/1) plants one flaw per rule. The check fails, annotates the offending lines and raises code-scanning alerts. **It is an intentional demo and is never merged.**
- The [`fixed`](https://github.com/OMAR424242/shiphound-demo/tree/fixed) branch is the same change with every flaw fixed the way shiphound's docs advise. Its check is green.

## Flaws planted in the PR

| Rule | Where in the PR |
| --- | --- |
| [`supabase/rls-disabled`](https://github.com/OMAR424242/shiphound#supabaserls-disabled) | `page_views` table without RLS, granted to `anon` (critical) |
| [`supabase/permissive-policy`](https://github.com/OMAR424242/shiphound#supabasepermissive-policy) | `select to anon using (true)` on `sessions`, `insert to anon with check (true)` on `feedback` |
| [`supabase/public-bucket`](https://github.com/OMAR424242/shiphound#supabasepublic-bucket) | `exports` bucket with `public = true` in `supabase/config.toml` |
| [`supabase/service-role-in-code`](https://github.com/OMAR424242/shiphound#supabaseservice-role-in-code) | fake service-role JWT hard-coded in `lib/analytics.ts` |
| [`supabase/service-role-in-client`](https://github.com/OMAR424242/shiphound#supabaseservice-role-in-client) | `SUPABASE_SERVICE_ROLE_KEY` read in a `"use client"` component |
| [`supabase/service-role-in-env`](https://github.com/OMAR424242/shiphound#supabaseservice-role-in-env) | fake key in a tracked `.env` |
| [`deps/not-found`](https://github.com/OMAR424242/shiphound#depsnot-found) | `supabase-rls-helper-utils` (npm) and `supabase-py-rls-helper` (PyPI) do not exist |
| [`deps/recently-published`](https://github.com/OMAR424242/shiphound#depsrecently-published) | `@dovetail-ts/supabase`, first published 2026-12-04 (stops firing 14 days later) |

All keys are fake: a JWT with a dummy signature, not a real credential.

## Screenshots

The failing check on the pull request:

![Pull request with failing shiphound check](docs/screenshots/pr-failing-check.png)

Annotations on the changed lines in "Files changed":

![shiphound annotations in Files changed](docs/screenshots/pr-files-annotations.png)

The failed workflow run:

![Workflow run summary](docs/screenshots/run-summary.png)

## Workflow

[`.github/workflows/shiphound.yml`](.github/workflows/shiphound.yml) runs shiphound (pinned to a commit SHA), then uploads the SARIF file with `if: always()` so results reach the Security tab even when the check blocks.

Back to [shiphound](https://github.com/OMAR424242/shiphound).
