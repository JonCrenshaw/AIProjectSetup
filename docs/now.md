# Now

*Updated: 2026-12-09 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M5 PR 10 merged (`test/m5-newcomer`): the newcomer test passed and is recorded in `docs/verification/m5-newcomer.md`. The paper run (site-only subagent) and the live run (throwaway local-only project) found gaps, now fixed in the tutorial; every install route now lives in the tutorial (step 2) and the README links there. Released so far: **0.6.0**; M5 PR 11 releases what comes after.

**Milestone:** M5 Guide is **active** ([`milestones/m5-guide.md`](milestones/m5-guide.md)): 11 PRs; PRs 1–10 done. M4 and earlier done. Next after M6: **M8 Unattended runs** (`P-unattended`, plan §14), before M7 (it keeps its number).

**In flight:**
- Check at the next start: the tutorial's fixes are live (https://joncrenshaw.github.io/AIProjectSetup/tutorial.html step 2 shows the desktop route, step 7 of the wrap says steps 8–10 are skipped for local-only).
- Maintainer's machine after the live run: the `aips` marketplace now comes from GitHub (0.6.0), not the local checkout, so skill edits don't load live until it's switched back; stale local-scope installs (0.1.0 in this repo's folder) still load here until uninstalled (`hosts/claude/notes.md`). The throwaway test folder can be deleted.
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Not checked: whether the CLI's `SessionStart` input has `model` (ADR 0028; the desktop app's doesn't), and whether a resumed session keeps its `session_id` (the hooks page doesn't say).
- Seen and not fixed: the desktop app runs no status line, and fires no `SessionEnd` when a session is closed or archived ([`hosts/claude/notes.md`](../hosts/claude/notes.md)). Recovery and the nudge don't depend on either.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M5 PR 11 (`docs/m5-close`): close M5 with the `milestone` skill (doc map pass, ideas pruned, feedback summary, the new checks) and release. Weigh there the open items from PR 4's log line (`P-docs` rows give new projects no roadmap row) and the new P-wrap feedback entry (the consistency-pass reviewer should list tracked files).
