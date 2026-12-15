# Now

*Updated: 2026-12-14 · last-reviewed (best practices): 2026-12-15 ([record](verification/practices-review-2026-12-15.md))*

**Active branch / PR:** none; M6 PR 8 (`chore/m6-refresh-routine`) merged. The cloud scheduled task `aips practices refresh` runs the refresh on the 1st and 15th at 06:00 UTC in the `aips-refresh` environment (setup in `hosts/claude/notes.md`). A ruleset on `main` with no bypass now requires a PR for every change (ADR 0043).

**Milestone:** **M6 Refresh + retrofit**, active, PRs 1–8 of 13 done (PR 8's first scheduled run not yet seen) ([`milestones/m6-refresh-retrofit.md`](milestones/m6-refresh-retrofit.md)); M5 and earlier done. After M6: **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number).

**In flight:**
- Maintainer's machine: `aips` 0.6.6 installed at user scope from the GitHub marketplace with auto-update on; the stuck clone and the stale local-scope install are gone (checked 2026-12-14). Skill edits in this checkout load only after a release, unless the marketplace is switched to the local folder (`hosts/claude/notes.md`).
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review. The merge guard in auto mode was answered from the docs on 2026-12-14 (it blocks; not seen live). Its `onFailure: "continue"` on Windows without Git Bash is from the docs too, not seen live.
- Seen, not fixed: `platform.claude.com` pages are cited (ADR 0042, for one), but `scripts/cited-pages.sh` doesn't list that host and the `aips-refresh` environment doesn't allow it, so the refresh doesn't check them. For the next practices refresh or a small fix.
- Seen, not fixed: the platform's context-windows page lists Mythos as a 1M model, but the nudge's model list doesn't have it (its flags come early there). For the next practices refresh.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic). If so, rename the matching `~/.claude/projects/` folder too, so session history and memory follow.
- Required reviews on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer. The no-approval, no-bypass ruleset is live (ADR 0043).

**Next concrete step:** M6 PR 9, `docs/m6-retrofit-design`: the ADR for `retrofit`. **Check at the next session start:** whether the refresh task's first run (15 Dec, 06:00 UTC) opened a draft PR from a `claude/refresh-2026-12-15` branch, and whether its transcript shows any blocked host. Use `/schedule` or the RemoteTrigger `list_runs` call, then record the run in the M6 log (PR 8's second done-when).
