# 0018. `new-project` makes one setup commit outside the wrap

- Status: Partly superseded by 0035 (the setup commit is no longer the only exception to 0009)
- Date: 2026-11-30

## Context
ADR 0009 says commits happen only inside `wrap`. But `start` and `wrap` both need a main branch that has at least one commit. `start` compares `now.md` with recent commits, and `wrap` diffs against the main branch and opens a PR against it. In a freshly set up project with no commits, the first `start` sees every setup file as uncommitted work and offers a recovery checkpoint by mistake. The first `wrap` then has no base branch for its PR.

## Decision
`new-project` may make exactly one commit, of the files it wrote, on the main branch, after the user says yes. It pushes nothing. That commit is the only exception to ADR 0009; everything after it goes through `wrap`. If the user declines, the skill says that the first `start` will see the setup as uncommitted.

## Consequences
- A generated project works with `start` and `wrap` from the first session.
- The setup files skip the wrap's consistency pass. That's acceptable because `new-project` already showed every file to the user and checked that no placeholders were left.
- ADR 0009 stays in force for all other commits.
