# Now

*Updated: 2026-12-19 · last-reviewed (best practices): 2026-12-15 ([record](verification/practices-review-2026-12-15.md))*

**Active branch / PR:** none; M8 PR 0 (`docs/m8-plan`), the planning PR, merged: the M8 doc, PR 13's wrap recorded (PR 12.5's last done-when), the auto-update answer, roadmap and idea changes. The `main` ruleset requires the `checks` CI job and "Allow auto-merge" is on (since 2026-12-18). The cloud task `aips practices refresh` runs on the 1st and 15th (setup in `hosts/claude/notes.md`).

**Milestone:** **M8 Unattended runs** planned 2026-12-18 ([`milestones/m8-unattended-runs.md`](milestones/m8-unattended-runs.md)); M6 and earlier done. Then M7 (second host), M9 (project records), M10 (domain audit; added at M8 planning).

**In flight:**
- Auto-update works: 0.9.1 arrived on its own at the first session start after its release (2026-12-18; `hosts/claude/notes.md`). 0.8.0 and 0.9.0 had been updated by hand before it could.
- Maintainer's machine: `aips` 0.9.1 at user scope (auto-updated 2026-12-18), 0.9.0 at project scope for one other project folder, plus a stale local-scope 0.6.9 install for a third folder. Skill edits in this checkout load only after a release, unless the marketplace is switched to the local folder (`hosts/claude/notes.md`).
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review. The merge guard in auto mode was answered from the docs on 2026-12-14 (it blocks; not seen live). Its `onFailure: "continue"` on Windows without Git Bash is from the docs too, not seen live.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic). If so, rename the matching `~/.claude/projects/` folder too, so session history and memory follow.
- Required reviews on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer. The no-approval, no-bypass ruleset is live (ADR 0043).

**Next concrete step:** M8 PR 1 (`feat/m8-trial-runs`): the trial-run maintainer skill, two or three hand-driven `claude -p` loops from a brief on a throwaway project (pick one from the gitignored `test-projects` idea).
