# Now

*Updated: 2026-12-08 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M5 PR 3 merged (`feat/m5-site-ci`, #50): the guide site skeleton (just-the-docs, internal docs excluded) and CI (gates + lychee link check); Pages builds from `main`, `/docs`

**Milestone:** M5 Guide is **active** ([`milestones/m5-guide.md`](milestones/m5-guide.md)): Pages site, tutorial, full pattern pages, tool pages (Claude Code, Codex stub), plus minimal CI and a `milestone` skill (plan and close, absorbing `P-milestone-review`). 11 PRs; PRs 1–3 done. M4 and earlier done.

**In flight:**
- Feedback log: all sent (issue #51, 5 entries, 2026-12-08); triage with `maintainer/triage-feedback/` when convenient.
- Check at the next start: https://joncrenshaw.github.io/AIProjectSetup/ serves the landing page from `main` (PR 3's done-when; seen at the end of the PR 3 wrap if possible, and recorded in the M5 log by PR 4 either way).
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Not checked: whether the CLI's `SessionStart` input has `model` (ADR 0028; the desktop app's doesn't), and whether a resumed session keeps its `session_id` (the hooks page doesn't say).
- Seen and not fixed: the desktop app runs no status line, and fires no `SessionEnd` when a session is closed or archived ([`hosts/claude/notes.md`](../hosts/claude/notes.md)). Recovery and the nudge don't depend on either.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M5 PR 4 (`feat/m5-milestone-skill`): the `milestone` skill with plan and close modes, retiring `P-milestone-review` into `P-milestones`' close (ADR), per the M5 doc's row.
