# Now

*Updated: 2026-12-19 · last-reviewed (best practices): 2026-12-15 ([record](verification/practices-review-2026-12-15.md))*

**Active branch / PR:** `claude/laughing-einstein-bzqcps` (M8 PR 2.5, deeper intake; cloud session, so not the `feat/m8-deeper-intake` name), draft PR open. Built: `new-project` step 1 "The idea, in rounds", the goldfish check (step 10.5), the git identity offer, `P-vision` (pattern, template, guide page, `paths.vision`), `retrofit`'s offers of both, ADR 0056 (accepted by the maintainer 2026-12-21), release 0.10.0. Gates pass. Before that, M8 PR 2 (`docs/m8-unattended-design`) merged with ADRs 0049–0055. The `main` ruleset requires the `checks` CI job and "Allow auto-merge" is on (since 2026-12-18). The cloud task `aips practices refresh` runs on the 1st and 15th (setup in `hosts/claude/notes.md`).

**Milestone:** **M8 Unattended runs** planned 2026-12-18 ([`milestones/m8-unattended-runs.md`](milestones/m8-unattended-runs.md)); M6 and earlier done. Then M7 (second host), M9 (project records), M10 (domain audit; added at M8 planning).

**In flight:**
- PR 1's trial project (the gitignored `test-projects` pool, candidate 4) becomes the maintainer's real project: they review its parked questions interactively. No more unattended loops there until PR 3's unattended mode ships, and later trials (PR 2.5 onward) use a fresh throwaway project.
- The `claude` CLI on the maintainer's PATH updates separately from the desktop app's copy: updated to 2.1.353 and signed in with the Pro plan on 2026-12-19 for the loops.
- Maintainer's machine: `aips` 0.9.1 at user scope (auto-updated 2026-12-18), 0.9.0 at project scope for one other project folder, plus a stale local-scope 0.6.9 install for a third folder. Skill edits in this checkout load only after a release, unless the marketplace is switched to the local folder (`hosts/claude/notes.md`).
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review. The merge guard in auto mode was answered from the docs on 2026-12-14 (it blocks; not seen live). Its `onFailure: "continue"` on Windows without Git Bash is from the docs too, not seen live.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic). If so, rename the matching `~/.claude/projects/` folder too, so session history and memory follow.
- Required reviews on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer. The no-approval, no-bypass ruleset is live (ADR 0043).

**Next concrete step:** PR 2.5's done-when, before the draft PR leaves draft: a live `new-project` run on a throwaway project with this branch's skills loaded (marketplace pointed at a local checkout of the branch; `hosts/claude/notes.md`), recorded in `verification/m8-trial-runs.md` (its PR 2.5 section).
