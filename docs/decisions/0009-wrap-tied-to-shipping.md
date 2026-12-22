# 0009. The wrap is tied to shipping

- Status: Partly superseded by 0035 (an early push and draft PR before the wrap, for checks that run only remotely; merges stay in the wrap), 0037 (the scheduled practices refresh commits, pushes and opens a draft PR without a wrap; merges stay in the wrap), [0047](0047-retrofit-fixes-and-wrap-waits-for-checks.md) (the wrap's yes covers waiting for the PR's checks and merging once they pass, through auto-merge where the repository requires a check), [0051](0051-unattended-authority.md) (an unattended run's brief is the yes for its own commits, pushes and draft PRs; merges stay in the wrap) and [0057](0057-standing-permission-and-intake-fixes.md) (a standing permission in the instructions file is a yes)
- Date: 2026-11-29

## Context
Work isn't really finished until it's merged. If the wrap depends on the user saying "wrap", the consistency check and notes triage get skipped when work is merged some other way.

## Decision
Commit, PR and merge happen only inside `wrap`. The agent offers the wrap at natural stopping points and never runs git steps without a yes. On Claude, a pre-command hook blocks `gh pr merge` if `now.md` wasn't updated on the branch.

## Consequences
- Every merge made through the agent passes through the consistency pass.
- Users who merge manually outside the agent bypass it; acceptable.
