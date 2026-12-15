# Now

*Updated: 2026-12-15 · last-reviewed (best practices): 2026-12-15 ([record](verification/practices-review-2026-12-15.md))*

**Active branch / PR:** none; M6 PR 10 (`feat/m6-retrofit`) merged as 0.7.0: the `retrofit` skill ([ADR 0044](decisions/0044-retrofit-design.md), [ADR 0045](decisions/0045-retrofit-baseline-and-found-answers.md)), offered by `start`, tried on two throwaway projects (milestone log). The cloud task `aips practices refresh` runs on the 1st and 15th (setup in `hosts/claude/notes.md`). A ruleset on `main` requires a PR for every change (ADR 0043).

**Milestone:** **M6 Refresh + retrofit**, active, PRs 1–10 of 13 done ([`milestones/m6-refresh-retrofit.md`](milestones/m6-refresh-retrofit.md)); M5 and earlier done. After M6: **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number).

**In flight:**
- Check at the next session start: the installed `aips` reaches 0.7.0 through auto-update, and `/aips:retrofit` is listed. This repo records no `plugin_version`, so `start` here doesn't offer retrofit.
- Maintainer's machine: `aips` 0.6.6 installed at user scope from the GitHub marketplace with auto-update on; the stuck clone and the stale local-scope install are gone (checked 2026-12-14). Skill edits in this checkout load only after a release, unless the marketplace is switched to the local folder (`hosts/claude/notes.md`).
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review. The merge guard in auto mode was answered from the docs on 2026-12-14 (it blocks; not seen live). Its `onFailure: "continue"` on Windows without Git Bash is from the docs too, not seen live.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic). If so, rename the matching `~/.claude/projects/` folder too, so session history and memory follow.
- Required reviews on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer. The no-approval, no-bypass ruleset is live (ADR 0043).

**Next concrete step:** M6 PR 11, `feat/m6-retrofit-settings`: retrofit brings host settings up to the current templates, and decide `autoUpdate` (ADR).
