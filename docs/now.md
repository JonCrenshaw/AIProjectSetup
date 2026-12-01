# Now

*Updated: 2026-11-30 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M3 PR 4 merged (`feat/m3-compaction`; plugin `0.3.0`)

**Milestone:** M3 Claude hooks, in progress ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)). M2 done ([`milestones/m2-setup-interview.md`](milestones/m2-setup-interview.md)).

**In flight:**
- M3 PR 4 done: `PreCompact` prints summary instructions and a git snapshot; `SessionStart` `compact` reloads `now.md` and the active milestone doc (first link in `now.md` into `paths.milestones`), capped at 9,000 characters because hook output over 10k reaches the context only as a ~2 KB preview. Confirmed live with two manual `/compact` runs. 30 hook tests (Git Bash, dash, WSL).
- M3 PR 3 done: `SessionStart` status and `SessionEnd` breadcrumb (`hosts/claude/hooks/`), `lib.sh`, `sh tests/hooks/run.sh` (16 cases; Git Bash, dash, WSL Ubuntu; macOS not run). Both hooks seen live in the desktop app. This repo now has `.setup/config.yml`, with the hook tests as its gate. Dogfooding needs `aips@aips` enabled for the folder (an untracked `.claude/settings.local.json`); registering the marketplace alone loads nothing.
- README now has a "How it works" section: setup interview → plan → milestone planning → one PR per session (start, work, wrap), and parking thoughts in `notes.txt` or with "note: …".

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** start M3 PR 5 (`feat/m3-merge-guard`): `PreToolUse` guard that blocks `gh pr merge` when `now.md` is unchanged on the branch.
