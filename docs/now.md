# Now

*Updated: 2026-12-14 · last-reviewed (best practices): 2026-12-14*

**Active branch / PR:** none; the side fix `fix/m6-hook-failures` merged (0.6.8): the merge guard fails open when it can't run (ADR 0041), and the nudge caps and floors `CLAUDE_CODE_AUTO_COMPACT_WINDOW` as Claude Code does (ADR 0042). M6 PR 7 (0.6.7) before it: the first refresh ([record](verification/practices-review-2026-12-14.md)).

**Milestone:** **M6 Refresh + retrofit**, active, PRs 1–7 of 13 done ([`milestones/m6-refresh-retrofit.md`](milestones/m6-refresh-retrofit.md)); M5 and earlier done. After M6: **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number).

**In flight:**
- Maintainer's machine: `aips` 0.6.6 installed at user scope from the GitHub marketplace with auto-update on; the stuck clone and the stale local-scope install are gone (checked 2026-12-14). Skill edits in this checkout load only after a release, unless the marketplace is switched to the local folder (`hosts/claude/notes.md`).
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review. The merge guard in auto mode was answered from the docs on 2026-12-14 (it blocks; not seen live). Its `onFailure: "continue"` on Windows without Git Bash is from the docs too, not seen live.
- Seen, not fixed: the platform's context-windows page lists Mythos as a 1M model, but the nudge's model list doesn't have it (its flags come early there). For the next practices refresh.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic). If so, rename the matching `~/.claude/projects/` folder too, so session history and memory follow.
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer. A no-approval ruleset that only blocks direct pushes is a separate question, for M6 PR 8 (ADR 0037).

**Next concrete step:** M6 PR 8, `chore/m6-refresh-routine`: set up the scheduled practices refresh per ADR 0037 and record its setup in `hosts/claude/notes.md` (schedule, environment and allowed domains, prompt; recheck the routines and cloud-environments pages first). Decide whether to add a no-bypass ruleset on `main` requiring a PR with no approvals.
