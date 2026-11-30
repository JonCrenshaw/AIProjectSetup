# Now

*Updated: 2026-11-30 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** `main` (M2 PR 4 merged)

**Milestone:** M2 Setup interview, in progress ([`milestones/m2-setup-interview.md`](milestones/m2-setup-interview.md)). M1 done.

**In flight:**
- M2 PR 4 merged: `catalog/templates/` (instructions file, `now.md`, decisions README with the ADR format, `feedback.md` header, milestone doc, idea file, inbox `.gitignore` line) plus a README documenting the `{{name}}` placeholder syntax and where each value comes from. Every template is linked from its pattern file.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.
- The test install (local marketplace `aips` pointing at this folder, plugin at local scope in a throwaway project) is still in the maintainer's Claude Code config; remove it or keep it for dogfooding.

**Next concrete step:** M2 PR 5 (`feat/m2-new-project`): `skills/new-project/SKILL.md` with the 10 interview steps (plan §6), generating files from `catalog/templates/` per its README, and the retrospective into `.setup/feedback.md`; instructions-file shim from `hosts/claude/notes.md`.
