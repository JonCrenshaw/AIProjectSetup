# Now

*Updated: 2026-12-01 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M3.5 PR 3 merged (`feat/m3.5-docs-pattern`: `P-docs`, doc map template, `paths.doc_map`, wrap and milestone-close steps)

**Milestone:** M3.5 Documentation standard ([`milestones/m3.5-documentation.md`](milestones/m3.5-documentation.md)). M3 Claude hooks paused after PR 5 ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)); resumes with PR 6 after M3.5. M2 done.

**In flight:**
- M3.5 PR 3 merged: `P-docs` written per [ADR 0022](decisions/0022-doc-map-core-pattern.md). The wrap's consistency pass reads the doc map and reports misses without blocking; `P-milestones` gained a close step (whole-map pass, idea pruning). `new-project` writes the four starter rows; the interview sub-step and suggested rows are PR 4. This repo has no doc map yet (PR 5).
- M3 PR 5 merged: `PreToolUse` merge guard. Not yet seen live: the hook loads only in a new session (M3 PR 9). Dogfooding needs `aips@aips` enabled for the folder (an untracked `.claude/settings.local.json`).

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M3.5 PR 4 (`feat/m3.5-interview`): `new-project` asks which explanations the project needs and suggests starter rows by project shape (code, non-code, data-heavy).
