# Now

*Updated: 2026-12-08 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M5 PR 7 merged (`docs/m5-pages-recommended`): full pages for `P-inbox`, `P-milestones`, `P-ideas`, `P-gates`, `P-permissions`; an "Available later" section for the optional patterns; a new "Working with EGM" page (`docs/egm.md`). The same PR adds M8 Unattended runs to the plan. A follow-up fix (`fix/m5-ideas-skills`) lists `milestone` and `start` as `P-ideas`' skills, matching its page. Released so far: **0.6.0**; M5 PR 11 releases what comes after.

**Milestone:** M5 Guide is **active** ([`milestones/m5-guide.md`](milestones/m5-guide.md)): Pages site, tutorial, full pattern pages, tool pages (Claude Code, Codex stub), plus minimal CI and a `milestone` skill (plan and close, absorbing `P-milestone-review`). 11 PRs; PRs 1–7 done. M4 and earlier done. Next after M6: **M8 Unattended runs** (`P-unattended`, plan §14), before M7 (it keeps its number).

**In flight:**
- Feedback log: all sent; #51 triaged (four changes, one already done) and closed by the triage PR.
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Not checked: whether the CLI's `SessionStart` input has `model` (ADR 0028; the desktop app's doesn't), and whether a resumed session keeps its `session_id` (the hooks page doesn't say).
- Seen and not fixed: the desktop app runs no status line, and fires no `SessionEnd` when a session is closed or archived ([`hosts/claude/notes.md`](../hosts/claude/notes.md)). Recovery and the nudge don't depend on either.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M5 PR 8 (`docs/m5-tutorial`): the tutorial, one path for a first-time user (install, `new-project`, the first `start` → work → `wrap`, what each file is for, where feedback goes), linking to the pattern pages and to the README's Requirements. Done when a fresh-context agent given only its text names every step and file without guessing.
