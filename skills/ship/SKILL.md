---
name: ship
description: Release workflow that verifies the work, cleans up the diff and merges it, through an auto-merged pull request into dev when the project has a dev branch, otherwise straight into main. Invoke explicitly with /ship.
disable-model-invocation: true
---

# /ship

Ship means merged. Invoking `/ship` is the approval to merge as described below. Still stop before a migration that drops data or a force-push.

1. **Verify.** Run the project's checks: typecheck, lint, tests, build. Exercise the changed behaviour for real. Fix failures; never skip or disable a check to get through.
2. **Clean up.** Read the full diff. Remove debug output, dead and commented-out code, stray files and unrelated changes. Confirm no secrets or `.env` files are included.
3. **Commit and push**, following the project's conventions.
4. **Merge.** Which way depends on whether the remote has a `dev` branch:
   - **There is a `dev` branch:** open a pull request into `dev`, never into `main`, and set it to auto-merge. If a check fails, fix it, push, and repeat until the pull request has merged. Moving `dev` on to `main` is not part of `/ship`.
   - **There is only `main`:** merge straight into `main` and push. No pull request.
5. **Confirm.** Check that the merge landed. If merging triggers a deployment, check its status, the URL and the logs. Do not start any other deployment.

Report: what shipped, into which branch, and how it was verified.
