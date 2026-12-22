# Now

*Updated: 2026-12-22 · last-reviewed (best practices): 2026-12-15 ([record](verification/practices-review-2026-12-15.md))*

**Active branch / PR:** none. M8 PR 3 (0.11.0, ADR 0058) merged: unattended mode in the skills, tried with three headless loops (done-when met). The `main` ruleset requires the `checks` CI job and "Allow auto-merge" is on (since 2026-12-18). The cloud task `aips practices refresh` runs on the 1st and 15th (setup in `hosts/claude/notes.md`).

**Milestone:** **M8 Unattended runs** planned 2026-12-18 ([`milestones/m8-unattended-runs.md`](milestones/m8-unattended-runs.md)); M6 and earlier done. Then M11 (current state without conflicts: who writes `now.md`, and when; added 2026-12-22), M7 (second host), M9 (project records), M10 (domain audit; added at M8 planning).

**In flight:**
- PR 3's trial project (`../aips-trial-splitbill`, with a private throwaway remote of the same name) has a run whose review the maintainer did on 2026-12-22: its question is answered and its first PR merged; the second PR and the close-out were left when this was written. Findings go into PR 4; delete both once PR 4 no longer needs them (maintainer's yes).
- PR 1's trial project (the gitignored `test-projects` pool, candidate 4) becomes the maintainer's real project: they review its parked questions interactively. No more unattended loops there until the driver ships (PR 4), and later trials (PR 2.5 onward) use a fresh throwaway project.
- The `claude` CLI on the maintainer's PATH updates separately from the desktop app's copy: updated to 2.1.353 and signed in with the Pro plan on 2026-12-19 for the loops.
- Maintainer's machine: `aips` 0.10.1 at user scope (seen 2026-12-22; 0.11.0 is out), 0.9.0 at project scope for one other project folder, plus a stale local-scope 0.6.9 install for a third folder. Skill edits in this checkout load only after a release, unless the marketplace is switched to the local folder (`hosts/claude/notes.md`).
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review. The merge guard in auto mode was answered from the docs on 2026-12-14 (it blocks; not seen live). Its `onFailure: "continue"` on Windows without Git Bash is from the docs too, not seen live.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic). If so, rename the matching `~/.claude/projects/` folder too, so session history and memory follow.
- Required reviews on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer. The no-approval, no-bypass ruleset is live (ADR 0043).

**Next concrete step:** M8 PR 4 (`feat/m8-loop-driver`): loops stop writing `now.md`, then the loop driver (milestone doc's PR table). Start from the findings of the trial run's review (in flight, above).
