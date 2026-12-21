# Now

*Updated: 2026-12-21 · last-reviewed (best practices): 2026-12-15 ([record](verification/practices-review-2026-12-15.md))*

**Active branch / PR:** none; M8 PR 2.5 (#87, branch `claude/laughing-einstein-bzqcps`, a cloud session's name in place of `feat/m8-deeper-intake`) merged, released as 0.10.0: `new-project` step 1 "The idea, in rounds", the goldfish check (step 10.5), the git identity offer, `P-vision` (pattern, template, guide page, `paths.vision`), `retrofit`'s offers of both, ADR 0056 (accepted by the maintainer 2026-12-21). Merged before its done-when trial, at the maintainer's request: the trial runs on the released version rather than a local-marketplace checkout of the branch, and nobody else appears to use the plugin yet (no outside issues, stars or forks; repository traffic 2026-12-21). The `main` ruleset requires the `checks` CI job and "Allow auto-merge" is on (since 2026-12-18). The cloud task `aips practices refresh` runs on the 1st and 15th (setup in `hosts/claude/notes.md`).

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

**Next concrete step:** PR 2.5's done-when on the released 0.10.0: once a session start has installed it (and `/reload-plugins` or a restart has loaded it; step 1 reads "The idea, in rounds"), run `new-project` on a fresh throwaway idea in `../aips-trial-<slug>/` (not the PR 1 trial project), and record in `verification/m8-trial-runs.md` (its PR 2.5 section) whether the rounds reach a vision doc, whether the goldfish check finds a gap that's answered before the first milestone, and whether the identity offer appears before the setup commit. Problems found ship as 0.10.1.
