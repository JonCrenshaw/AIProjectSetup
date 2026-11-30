# Now

*Updated: 2026-11-30 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** `main` (M3 PR 3 merged; plugin `0.3.0`)

**Milestone:** M3 Claude hooks, in progress ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)). M2 done ([`milestones/m2-setup-interview.md`](milestones/m2-setup-interview.md)).

**In flight:**
- M3 PR 3 done: `SessionStart` status and `SessionEnd` breadcrumb (`hosts/claude/hooks/`), `lib.sh`, `sh tests/hooks/run.sh` (16 cases; Git Bash, dash, WSL Ubuntu; macOS not run). Both hooks seen live in the desktop app. This repo now has `.setup/config.yml`, with the hook tests as its gate. Dogfooding needs `aips@aips` enabled for the folder (an untracked `.claude/settings.local.json`); registering the marketplace alone loads nothing.
- Follow-up docs PR (`docs/m3-readme-process`): a README overview of the process from the user's side (interview → plan → milestone planning into PRs → one PR per session; `notes.txt` and "note: …"). Can go before or after PR 4.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M3 PR 4 (`feat/m3-compaction`): `PreCompact` summary instructions plus a short git snapshot, and the `SessionStart` `compact` reload of `now.md` and the active milestone doc.
