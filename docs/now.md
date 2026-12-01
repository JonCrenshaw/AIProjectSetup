# Now

*Updated: 2026-12-01 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M3.5 PR 1 merged (`docs/m3.5-milestone-plan`: the milestone doc)

**Milestone:** M3.5 Documentation standard ([`milestones/m3.5-documentation.md`](milestones/m3.5-documentation.md)). M3 Claude hooks paused after PR 5 ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)); resumes with PR 6 after M3.5. M2 done.

**In flight:**
- M3.5 planned: each project (code or non-code) keeps a doc map (kind of explanation → home → when to check it), a new core pattern `P-docs`, filled by the interview and checked by the wrap. Planning review recorded in the doc's log; plan §14 M3.5, M5 and M6 rows updated; new idea `data-project-doc-spec`; the five unowned optional patterns from plan §5 moved to `docs/ideas/pattern-*.md`.
- M3 PR 5 merged: `PreToolUse` merge guard. Not yet seen live: the hook loads only in a new session (M3 PR 9). Dogfooding needs `aips@aips` enabled for the folder (an untracked `.claude/settings.local.json`).

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M3.5 PR 2 (`docs/m3.5-docs-research`): research current documentation practice from sources with a subagent, answer the doc's design questions, and write the `P-docs` ADR.
