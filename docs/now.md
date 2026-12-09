# Now

*Updated: 2026-12-09 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M5 PR 9 merged (`docs/m5-tool-pages`): tool pages under `docs/hosts/` (`claude-code.md`, `codex.md` stub, `other-tools.md`, a Tools index), every behavior claim linked to its source; the link check now really checks absolute github.com links (it had skipped them since PR 3), with a regression test. Released so far: **0.6.0**; M5 PR 11 releases what comes after.

**Milestone:** M5 Guide is **active** ([`milestones/m5-guide.md`](milestones/m5-guide.md)): Pages site, tutorial, full pattern pages, tool pages (Claude Code, Codex stub), plus minimal CI and a `milestone` skill (plan and close, absorbing `P-milestone-review`). 11 PRs; PRs 1–9 done. M4 and earlier done. Next after M6: **M8 Unattended runs** (`P-unattended`, plan §14), before M7 (it keeps its number).

**In flight:**
- Feedback log: all sent; #51 triaged (four changes, one already done) and closed by the triage PR.
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Not checked: whether the CLI's `SessionStart` input has `model` (ADR 0028; the desktop app's doesn't), and whether a resumed session keeps its `session_id` (the hooks page doesn't say).
- Seen and not fixed: the desktop app runs no status line, and fires no `SessionEnd` when a session is closed or archived ([`hosts/claude/notes.md`](../hosts/claude/notes.md)). Recovery and the nudge don't depend on either.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M5 PR 10 (`test/m5-newcomer`): the newcomer test on the live site, once PR 9's pages are served. A fresh-context agent that has read none of the repo follows https://joncrenshaw.github.io/AIProjectSetup/ on a throwaway project (rules in ADR 0033, point 6); record the run in `docs/verification/m5-newcomer.md` and fix what it shows. First check the Tools pages are in the live nav.
