# Now

*Updated: 2026-12-11 · last-reviewed (best practices): 2026-12-09*

**Active branch / PR:** none; M6 PR 5 merged: [`maintainer/refresh-practices/SKILL.md`](../maintainer/refresh-practices/SKILL.md) checks every cited claim against its page, reads the sources due, writes the dated record and drafts the changes (ADR 0037). Its dry run flagged a planted stale figure and named all six citing files (M6 log).

**Milestone:** **M6 Refresh + retrofit**, active, PRs 1–5 of 13 done ([`milestones/m6-refresh-retrofit.md`](milestones/m6-refresh-retrofit.md)); M5 and earlier done. After M6: **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number).

**In flight:**
- Maintainer's machine: the `aips` marketplace comes from GitHub, not the local checkout, so skill edits don't load live until it's switched back. Its local clone was stuck at 0.6.0 after an update that fetched nothing (`hosts/claude/notes.md`): re-add the marketplace or install the CLI and update. No `claude` CLI is installed; stale local-scope installs (0.1.0 in this repo's folder) still load here until uninstalled (`hosts/claude/notes.md`). The throwaway test folder can be deleted.
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code (CLI `SessionStart` `model`, `session_id` on resume, desktop status line and `SessionEnd`, `merge-guard.sh` in auto mode) now live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review.

**Blocked / waiting on maintainer:**
- "Enforce HTTPS" on the repo's Pages settings: on 2026-12-10 plain `http://aips.joncrenshaw.net/` still returned 200 with no redirect. Tick it if it isn't ticked (the domain is verified and HTTPS works).
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer. A no-approval ruleset that only blocks direct pushes is a separate question, for M6 PR 8 (ADR 0037).

**Next concrete step:** M6 PR 6, `feat/m6-outdated-feedback`: the `outdated` feedback type, which routes to the refresh's source check (see the M6 doc's PR table).
