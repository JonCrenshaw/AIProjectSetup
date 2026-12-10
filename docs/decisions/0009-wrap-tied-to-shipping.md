# 0009. The wrap is tied to shipping

- Status: Partly superseded by 0035 (an early push and draft PR before the wrap, for checks that run only remotely; merges stay in the wrap) and 0037 (the scheduled practices refresh commits, pushes and opens a draft PR without a wrap; merges stay in the wrap)
- Date: 2026-11-29

## Context
Work isn't really finished until it's merged. If the wrap depends on the user saying "wrap", the consistency check and notes triage get skipped when work is merged some other way.

## Decision
Commit, PR and merge happen only inside `wrap`. The agent offers the wrap at natural stopping points and never runs git steps without a yes. On Claude, a pre-command hook blocks `gh pr merge` if `now.md` wasn't updated on the branch.

## Consequences
- Every merge made through the agent passes through the consistency pass.
- Users who merge manually outside the agent bypass it; acceptable.
