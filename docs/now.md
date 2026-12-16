# Now

*Updated: 2026-12-15 · last-reviewed (best practices): 2026-12-15 ([record](verification/practices-review-2026-12-15.md))*

**Active branch / PR:** none; M6 PR 11 (`feat/m6-retrofit-settings`) merged as 0.8.0: `retrofit` step 4 compares existing host settings with the current template, and plugin auto-update is a setup question (`permissions.auto_update`) ([ADR 0046](decisions/0046-retrofit-host-settings-and-auto-update.md)); tried twice on a throwaway project (milestone log). Process feedback sent as issue #79. The cloud task `aips practices refresh` runs on the 1st and 15th (setup in `hosts/claude/notes.md`). A ruleset on `main` requires a PR for every change (ADR 0043).

**Milestone:** **M6 Refresh + retrofit**, active, PRs 1–11 of 13 done ([`milestones/m6-refresh-retrofit.md`](milestones/m6-refresh-retrofit.md)); M5 and earlier done. After M6: **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number).

**In flight:**
- Check at the next session start: the installed `aips` reaches 0.8.0 through auto-update (0.7.0 arrived that way, checked 2026-12-15).
- Open from PR 11's trials, for PR 12 or 13 (ADR 0045's baseline): the upgrade baseline proposes `AGENTS.md`/`now.md` though their content needs interview answers the project never gave (point to the adopt path for those?), and doesn't say whether a `patterns` list without core IDs is a gap. PR 12's real run may settle it.
- Maintainer's machine: `aips` 0.7.0 installed at user scope (seen 2026-12-15) from the GitHub marketplace with auto-update on; the stuck clone and the stale local-scope install are gone (checked 2026-12-14). Skill edits in this checkout load only after a release, unless the marketplace is switched to the local folder (`hosts/claude/notes.md`).
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review. The merge guard in auto mode was answered from the docs on 2026-12-14 (it blocks; not seen live). Its `onFailure: "continue"` on Windows without Git Bash is from the docs too, not seen live.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic). If so, rename the matching `~/.claude/projects/` folder too, so session history and memory follow.
- Required reviews on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer. The no-approval, no-bypass ruleset is live (ADR 0043).

**Next concrete step:** M6 PR 12, `test/m6-retrofit-run`: run `retrofit` on the maintainer's earlier data project, in that project's repository; record it in `docs/verification/m6-retrofit.md` (project described generically).
