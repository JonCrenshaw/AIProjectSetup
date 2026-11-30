# Now

*Updated: 2026-11-30 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** `main` (M2 PR 5 merged)

**Milestone:** M2 Setup interview, in progress ([`milestones/m2-setup-interview.md`](milestones/m2-setup-interview.md)). M1 done.

**In flight:**
- M2 PR 5 merged: `skills/new-project/SKILL.md` runs the 10-step interview, shows the file list, writes from `catalog/templates/` plus the host shim (`hosts/claude/templates/CLAUDE.md`), and logs the retrospective as `new-project.<step>` entries. Not yet run for real; PR 6 does that.

**Blocked / waiting on maintainer:**
- Versioning: users who installed from GitHub stay on the cached copy until `version` in `plugin.json` changes (still `0.1.0`, so they don't get `new-project`). Decide when to bump (e.g. `0.2.0` when M2 closes) and whether that needs an ADR (plan §13).
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.
- The test install (local marketplace `aips` pointing at this folder, plugin at local scope in a throwaway project) is still in the maintainer's Claude Code config; remove it or keep it for dogfooding.

**Next concrete step:** M2 PR 6 (`test/m2-end-to-end`): install the plugin locally, run `new-project` in a new empty folder outside this repo, then `start` → `wrap` on the result; record in `docs/verification/m2-end-to-end.md` and fix what the run shows.
