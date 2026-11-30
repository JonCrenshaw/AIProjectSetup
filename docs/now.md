# Now

*Updated: 2026-11-30 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** `main` (M3 milestone doc merged; plugin `0.3.0`)

**Milestone:** M3 Claude hooks, planned ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)). M2 done ([`milestones/m2-setup-interview.md`](milestones/m2-setup-interview.md)).

**In flight:**
- M3 milestone doc merged: 9 PRs, starting with hook design and verification (PR 2). Includes the 60% context nudge and the recovery reader agent; the reviewer agent waits.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.
- The local marketplace `aips` (pointing at this folder) stays in the maintainer's Claude Code config for dogfooding; the old throwaway-project install can be removed.

**Next concrete step:** M3 PR 2 (`feat/m3-hook-design`): answer the open questions in the milestone doc from the hook docs, record them in `docs/verification/m3-hooks.md`, and write the hook-set ADR.
