# Now

*Updated: 2026-12-09 · last-reviewed (best practices): 2026-12-09*

**Active branch / PR:** none; the 2026-12-09 practices review merged (`fix/m6-practices-review`) and released as **0.6.2** ([record](verification/practices-review-2026-12-09.md)): permissions follow the host's mode, with no `ask` rules (ADR 0036); subagents are for parallel work, noisy output and fresh-eyes review (`P-context`); four stale doc statements fixed; review findings cite a file and quote or say "unverified" (`wrap`, `milestone`); ideas, the M6 row (`maintainer/sources.md` first) and the M7 row (rescope for Codex) updated.

**Milestone:** none active. M5 Guide is **done** ([`milestones/m5-guide.md`](milestones/m5-guide.md)); M4 and earlier done. Next: **M6 Refresh + retrofit** (plan §14), then **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number).

**In flight:**
- Maintainer's machine after the live run: the `aips` marketplace now comes from GitHub (0.6.x), not the local checkout, so skill edits don't load live until it's switched back; stale local-scope installs (0.1.0 in this repo's folder) still load here until uninstalled (`hosts/claude/notes.md`). The throwaway test folder can be deleted.
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code (CLI `SessionStart` `model`, `session_id` on resume, desktop status line and `SessionEnd`, `merge-guard.sh` in auto mode) now live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** plan M6 with the `milestone` skill (plan mode). The M5 close's "For planning" clause, the M6 row (`maintainer/sources.md` first, from the review's candidates) and the new idea [`feedback-outdated-type`](ideas/feedback-outdated-type.md) list what to pick up.
