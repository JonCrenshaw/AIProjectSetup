# Now

*Updated: 2026-12-14 · last-reviewed (best practices): 2026-12-14*

**Active branch / PR:** none; M6 PR 7 merged (0.6.7): the first refresh ([record](verification/practices-review-2026-12-14.md), 17 findings applied) and the retirement check in `refresh-practices` (ADR 0040).

**Milestone:** **M6 Refresh + retrofit**, active, PRs 1–7 of 13 done ([`milestones/m6-refresh-retrofit.md`](milestones/m6-refresh-retrofit.md)); M5 and earlier done. After M6: **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number).

**In flight:**
- Maintainer's machine: `aips` 0.6.6 installed at user scope from the GitHub marketplace with auto-update on; the stuck clone and the stale local-scope install are gone (checked 2026-12-14). Skill edits in this checkout load only after a release, unless the marketplace is switched to the local folder (`hosts/claude/notes.md`).
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review. The merge guard in auto mode was answered from the docs on 2026-12-14 (it blocks; not seen live). The next step's fix also updates the README's and tutorial's Git Bash lines.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic). If so, rename the matching `~/.claude/projects/` folder too, so session history and memory follow.
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer. A no-approval ruleset that only blocks direct pushes is a separate question, for M6 PR 8 (ADR 0037).

**Next concrete step:** `fix/m6-hook-failures` (outside the PR table, like 0.6.5): the two code fixes the 2026-12-14 review described (findings 1 and 2). Set `"onFailure": "continue"` on both merge-guard entries in `hosts/claude/hooks/hooks.json`, so a guard that can't run doesn't block `gh pr merge` on Windows without Git Bash. Make `context-nudge.sh` cap the window at 200000 when the 1M hold is on and floor it at 100000. Add tests, drop "being fixed" from the Claude Code page, and release a patch. Then PR 8.
