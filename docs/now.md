# Now

*Updated: 2026-12-07 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; a small docs PR merged after M5 PR 1 (M6 row gains a check for upstream changes that break what we rely on; idea `nudge-reads-autocompact-setting`), from the cloud session branch `ccr-2dfe0380-b9dycx`

**Milestone:** M5 Guide is **active** ([`milestones/m5-guide.md`](milestones/m5-guide.md)): Pages site, tutorial, full pattern pages, tool pages (Claude Code, Codex stub), plus minimal CI and a `milestone` skill (plan and close, absorbing `P-milestone-review`). 11 PRs; PR 1 done. M4 and earlier done.

**In flight:**
- Feedback log: 3 unsent (P-milestones ×2, P-adr; 2026-12-05 to 2026-12-07), below the threshold.
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Not checked: whether the CLI's `SessionStart` input has `model` (ADR 0028; the desktop app's doesn't), and whether a resumed session keeps its `session_id` (the hooks page doesn't say).
- Seen and not fixed: the desktop app runs no status line, and fires no `SessionEnd` when a session is closed or archived ([`hosts/claude/notes.md`](../hosts/claude/notes.md)). Recovery and the nudge don't depend on either.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M5 PR 2 (`docs/m5-site-design`): research GitHub Pages publishing, the build and link checking from sources (a subagent), answer the six design questions in the M5 doc, and record them in an ADR.
