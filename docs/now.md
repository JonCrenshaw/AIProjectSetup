# Now

*Updated: 2026-12-11 · last-reviewed (best practices): 2026-12-09*

**Active branch / PR:** none; an inbox triage merged (`docs/m6-guide-why`, outside the PR table): the guide home page has a "Why use it" section and a "When you don't need it" line; plan §16 has a risk row for scaffolding going stale or being overtaken by built-in features; PR 7 now also adds a retirement check to `refresh-practices` (ADR amending 0037); M8 gained a design question on defining subagents. Before that, PR 6 (0.6.6) shipped the `outdated` feedback type (ADR 0039).

**Milestone:** **M6 Refresh + retrofit**, active, PRs 1–6 of 13 done ([`milestones/m6-refresh-retrofit.md`](milestones/m6-refresh-retrofit.md)); M5 and earlier done. After M6: **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number).

**In flight:**
- Maintainer's machine: the `aips` marketplace comes from GitHub, not the local checkout, so skill edits don't load live until it's switched back. Its local clone was stuck at 0.6.0 after an update that fetched nothing (`hosts/claude/notes.md`): re-add the marketplace or install the CLI and update. No `claude` CLI is installed; stale local-scope installs (0.1.0 in this repo's folder) still load here until uninstalled (`hosts/claude/notes.md`). The throwaway test folder can be deleted.
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code (CLI `SessionStart` `model`, `session_id` on resume, desktop status line and `SessionEnd`, `merge-guard.sh` in auto mode) now live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review.

**Blocked / waiting on maintainer:**
- "Enforce HTTPS" on the repo's Pages settings: on 2026-12-10 plain `http://aips.joncrenshaw.net/` still returned 200 with no redirect. Tick it if it isn't ticked (the domain is verified and HTTPS works).
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer. A no-approval ruleset that only blocks direct pushes is a separate question, for M6 PR 8 (ADR 0037).

**Next concrete step:** M6 PR 7, `chore/m6-first-refresh`: run `refresh-practices` for real (the review is due by 2026-12-23); this PR is the refresh PR, and it also adds the retirement check with its ADR (see the M6 doc's PR table).
