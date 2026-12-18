# Now

*Updated: 2026-12-18 · last-reviewed (best practices): 2026-12-15 ([record](verification/practices-review-2026-12-15.md))*

**Active branch / PR:** none; M6 PR 12.5 (`feat/m6-retrofit-fixes`) merged as release 0.9.0: [ADR 0047](decisions/0047-retrofit-fixes-and-wrap-waits-for-checks.md). `retrofit` gains PR 12's six findings; the wrap's yes covers waiting for the PR's checks and merging once they pass (auto-merge where the main branch requires a check and the repo allows it, else a foreground watch of up to 30 minutes); `start` reports a PR `now.md` calls merged that is still open; a new contract capability, "Wait for PR checks" ([research](verification/m6-wait-for-checks.md)). **Repo settings changed 2026-12-18 with the maintainer's yes:** the `main` ruleset requires the `checks` CI job, and "Allow auto-merge" is on. The cloud task `aips practices refresh` runs on the 1st and 15th (setup in `hosts/claude/notes.md`).

**Milestone:** **M6 Refresh + retrofit**, active, PRs 1–12.5 of 14 done; PR 12.5's live checks still to run ([`milestones/m6-refresh-retrofit.md`](milestones/m6-refresh-retrofit.md)); M5 and earlier done. After M6: **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number); then **M9 Project records** (costs and invoices; added 2026-12-18).

**In flight:**
- Auto-update didn't bring 0.8.0 on 2026-12-15: it took a manual `claude plugin update`. Check at the next session start whether 0.9.0 arrived on its own.
- Open from PR 11's trials, for PR 12.5 or 13 (ADR 0045's baseline): the upgrade baseline proposes `AGENTS.md`/`now.md` though their content needs interview answers the project never gave (point to the adopt path for those?), and doesn't say whether a `patterns` list without core IDs is a gap. PR 12's runs didn't hit either one.
- Maintainer's machine: `aips` 0.8.0 installed at user scope (seen 2026-12-15), plus a stale local-scope 0.6.9 install for one other project folder from the GitHub marketplace with auto-update on; the stuck clone and the stale local-scope install are gone (checked 2026-12-14). Skill edits in this checkout load only after a release, unless the marketplace is switched to the local folder (`hosts/claude/notes.md`).
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review. The merge guard in auto mode was answered from the docs on 2026-12-14 (it blocks; not seen live). Its `onFailure: "continue"` on Windows without Git Bash is from the docs too, not seen live.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic). If so, rename the matching `~/.claude/projects/` folder too, so session history and memory follow.
- Required reviews on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer. The no-approval, no-bypass ruleset is live (ADR 0043).

**Next concrete step:** install 0.9.0 (`claude plugin update aips@aips --scope user`, unless auto-update brings it: see In flight), then run PR 12.5's done-when checks and record them in [`verification/m6-wait-for-checks.md`](verification/m6-wait-for-checks.md) and `m6-retrofit.md`: a wrap whose PR checks are still running merges once they pass (M6 PR 13's own wrap will do), and `retrofit` on two throwaway projects (one with its own start command; one with work in flight and no settings file). Then M6 PR 13, the close.
