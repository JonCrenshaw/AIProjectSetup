# Now

*Updated: 2026-12-09 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M5 PR 11 merged (`docs/m5-close`): M5 closed with the `milestone` skill (close recorded in the milestone doc's last log line) and released as **0.6.1** (the finished guide, `wrap`'s reviewer lists files from git, `new-project` asks where the roadmap lives).

**Milestone:** none active. M5 Guide is **done** ([`milestones/m5-guide.md`](milestones/m5-guide.md)); M4 and earlier done. Next: **M6 Refresh + retrofit** (plan §14), then **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number).

**In flight:**
- Maintainer's machine after the live run: the `aips` marketplace now comes from GitHub (0.6.x), not the local checkout, so skill edits don't load live until it's switched back; stale local-scope installs (0.1.0 in this repo's folder) still load here until uninstalled (`hosts/claude/notes.md`). The throwaway test folder can be deleted.
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Not checked: whether the CLI's `SessionStart` input has `model` (ADR 0028; the desktop app's doesn't), and whether a resumed session keeps its `session_id` (the hooks page doesn't say).
- Seen and not fixed: the desktop app runs no status line, and fires no `SessionEnd` when a session is closed or archived ([`hosts/claude/notes.md`](../hosts/claude/notes.md)). Recovery and the nudge don't depend on either.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** plan M6 with the `milestone` skill (plan mode). The practices review is due by 2026-12-13 (`last-reviewed` 2026-11-29): run it first, by hand (M6 builds `refresh-practices`). The M5 close's "For planning" clause lists what to pick up.
