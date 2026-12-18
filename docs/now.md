# Now

*Updated: 2026-12-18 · last-reviewed (best practices): 2026-12-15 ([record](verification/practices-review-2026-12-15.md))*

**Active branch / PR:** none; M6 PR 13 (`docs/m6-close`), the close, merged as release 0.9.1: PR 12.5's retrofit live checks ([record](verification/m6-retrofit.md#pr-125s-live-checks-retrofit-090-on-two-throwaway-projects)), the retrofit fixes from them ([ADR 0048](decisions/0048-retrofit-fixes-from-live-checks.md)), and the close. Its wrap was the first to wait for checks (auto-merge on the required `checks` job). **Repo settings changed 2026-12-18 with the maintainer's yes:** the `main` ruleset requires the `checks` CI job, and "Allow auto-merge" is on. The cloud task `aips practices refresh` runs on the 1st and 15th (setup in `hosts/claude/notes.md`).

**Milestone:** **M6 Refresh + retrofit** done 2026-12-18 ([`milestones/m6-refresh-retrofit.md`](milestones/m6-refresh-retrofit.md), close in its last log line); M5 and earlier done. Next: **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number); then **M9 Project records** (costs and invoices; added 2026-12-18).

**In flight:**
- Auto-update brought neither 0.8.0 (2026-12-15) nor 0.9.0 (2026-12-18): both took a manual `claude plugin update aips@aips --scope user`. Open question in `hosts/claude/notes.md`; check at the next session start whether 0.9.1 arrived on its own.
- Maintainer's machine: `aips` 0.9.0 at user scope and at project scope for one other project folder (updated 2026-12-18), plus a stale local-scope 0.6.9 install for a third folder. Skill edits in this checkout load only after a release, unless the marketplace is switched to the local folder (`hosts/claude/notes.md`).
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review. The merge guard in auto mode was answered from the docs on 2026-12-14 (it blocks; not seen live). Its `onFailure: "continue"` on Windows without Git Bash is from the docs too, not seen live.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic). If so, rename the matching `~/.claude/projects/` folder too, so session history and memory follow.
- Required reviews on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer. The no-approval, no-bypass ruleset is live (ADR 0043).

**Next concrete step:** plan M8 (`milestone` skill, plan mode; the M6 close's last log line lists what it picks up). In that PR, first record what PR 13's wrap did in [`verification/m6-wait-for-checks.md`](verification/m6-wait-for-checks.md): auto-merge turned on, how long `checks` took, whether `gh pr checks` reported no checks right after the PR opened, and the merge. That closes PR 12.5's last done-when.
