# Now

*Updated: 2026-12-07 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M5 PR 2 merged (`docs/m5-site-design`): ADR 0033 answers the six site design questions

**Milestone:** M5 Guide is **active** ([`milestones/m5-guide.md`](milestones/m5-guide.md)): Pages site, tutorial, full pattern pages, tool pages (Claude Code, Codex stub), plus minimal CI and a `milestone` skill (plan and close, absorbing `P-milestone-review`). 11 PRs; PRs 1–2 done. M4 and earlier done.

**In flight:**
- Feedback log: 3 unsent (P-milestones ×2, P-adr; 2026-12-05 to 2026-12-07), below the threshold.
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Not checked: whether the CLI's `SessionStart` input has `model` (ADR 0028; the desktop app's doesn't), and whether a resumed session keeps its `session_id` (the hooks page doesn't say).
- Seen and not fixed: the desktop app runs no status line, and fires no `SessionEnd` when a session is closed or archived ([`hosts/claude/notes.md`](../hosts/claude/notes.md)). Recovery and the nudge don't depend on either.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M5 PR 3 (`feat/m5-site-ci`): first check ADR 0033's four open points (`remote_theme: just-the-docs` on a branch build, untitled pages in its nav, heading anchors matching github.com's, lychee `--remap`), then build the site skeleton and the CI workflow; the maintainer turns Pages on (branch `main`, `/docs`).
