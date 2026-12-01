# Now

*Updated: 2026-12-01 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M3.5 PR 4 merged (`feat/m3.5-interview`: `new-project` doc-map step, suggested rows by shape in `P-docs`)

**Milestone:** M3.5 Documentation standard ([`milestones/m3.5-documentation.md`](milestones/m3.5-documentation.md)). M3 Claude hooks paused after PR 5 ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)); resumes with PR 6 after M3.5. M2 done.

**In flight:**
- M3.5 PRs 3–4 merged: `P-docs` per [ADR 0022](decisions/0022-doc-map-core-pattern.md), with the wrap and milestone-close checks. `new-project` step 7 (later steps now 8–11) suggests rows by shape (code, non-code, data-heavy add-on); a row may name a planned home not yet written. Tested on three answer sets with a fresh-context agent, not yet on a real `new-project` run (PR 6). This repo has no doc map yet (PR 5).
- M3 PR 5 merged: `PreToolUse` merge guard. Not yet seen live: the hook loads only in a new session (M3 PR 9). Dogfooding needs `aips@aips` enabled for the folder (an untracked `.claude/settings.local.json`).

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M3.5 PR 5 (`docs/m3.5-adopt`): write this repo's own doc map, move the ad hoc rules (README Requirements, `now.md`, ADRs, verification notes) into it, and fix docs that don't fit; `AGENTS.md` stays under ~150 lines.
