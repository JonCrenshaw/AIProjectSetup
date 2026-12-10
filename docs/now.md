# Now

*Updated: 2026-12-09 · last-reviewed (best practices): 2026-12-09*

**Active branch / PR:** none; `docs/m6-auto-update` merged and released as **0.6.3**: the tutorial, the Claude Code page and `new-project`'s report tell users to turn on plugin auto-update. Before it, the 2026-12-09 practices review merged as **0.6.2** ([record](verification/practices-review-2026-12-09.md); ADR 0036).

**Milestone:** none active. M5 Guide is **done** ([`milestones/m5-guide.md`](milestones/m5-guide.md)); M4 and earlier done. Next: **M6 Refresh + retrofit** (plan §14), then **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number).

**In flight:**
- Maintainer's machine: the `aips` marketplace comes from GitHub, not the local checkout, so skill edits don't load live until it's switched back. Its local clone was stuck at 0.6.0 after an update that fetched nothing (`hosts/claude/notes.md`): re-add the marketplace or install the CLI and update. No `claude` CLI is installed; stale local-scope installs (0.1.0 in this repo's folder) still load here until uninstalled (`hosts/claude/notes.md`). The throwaway test folder can be deleted.
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code (CLI `SessionStart` `model`, `session_id` on resume, desktop status line and `SessionEnd`, `merge-guard.sh` in auto mode) now live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** plan M6 with the `milestone` skill (plan mode). The M5 close's "For planning" clause, the M6 row (`maintainer/sources.md` first, from the review's candidates) and the new idea [`feedback-outdated-type`](ideas/feedback-outdated-type.md) list what to pick up.
