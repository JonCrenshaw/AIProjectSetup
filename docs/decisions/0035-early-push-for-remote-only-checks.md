# 0035. An early push and draft PR before the wrap, for checks that run only remotely

- Status: Accepted; partly superseded by 0037 (a second exception: the scheduled practices refresh); partly superseded by [0051](0051-unattended-authority.md) (an unattended run pushes and opens draft PRs on the brief's yes)
- Date: 2026-12-08

## Context
ADR 0009 says commit, PR and merge happen only inside `wrap`, and ADR 0018 made the setup commit its only exception. Some checks can only run remotely: CI on a pull request, a hosted preview built from a pushed branch. Verifying such a change before the wrap means pushing the work branch and opening a PR. Nothing in `P-wrap` said how, so a session had to stop, ask for an exception, and improvise: commit, push and open a draft PR mid-work, with planted test commits to revert (feedback #51).

Options: keep the rule and ask each time (what happened, with no shared shape for the steps); run the remote check only inside the wrap, after the commit (a failing check then means a second round of fixes inside the wrap); or allow an early push with a yes and let the wrap finish the same PR.

## Decision
When a check can only run remotely, the agent may, with the user's yes for that push, commit the work so far, push the work branch and open a **draft** PR before the wrap. Never a push to the main branch, never a merge. Test commits planted for the check are reverted before the wrap. The wrap then runs as usual (checkpoint, consistency pass, gates) and finishes the same PR: it commits the rest on the existing branch, updates the PR's body and marks it ready, then merges.

## Consequences
- Merges still happen only inside the wrap, so every merge made through the agent still passes the consistency pass, which was ADR 0009's reason.
- Remote-only checks get one shape across projects instead of an exception negotiated each time. A squash merge keeps the early and planted commits out of the main branch.
- Partly supersedes ADR 0009 (commits, pushes and draft PRs may come before the wrap in this case) and ADR 0018 (the setup commit is no longer the only exception).
- Projects set up earlier have "Commits, PRs and merges happen only as part of a wrap" in their instructions file, so their agents keep asking each time. To get the exception, copy the new line from `P-wrap`'s snippet.
