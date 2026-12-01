# Now

*Updated: 2026-12-01 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M3 PR 5 merged (`feat/m3-merge-guard`; plugin `0.3.0`, hooks released in `0.4.0` at PR 9)

**Milestone:** M3 Claude hooks, in progress ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)). M2 done ([`milestones/m2-setup-interview.md`](milestones/m2-setup-interview.md)).

**In flight:**
- M3 PR 5 done: `PreToolUse` merge guard (`hosts/claude/hooks/merge-guard.sh`). It blocks `gh pr merge` (exit 2) unless `now.md` has a committed change on the branch since it left the base branch. A named PR must be for the checked-out branch, looked up with `gh pr view`. It respects `wrap.merge: false`. 51 hook tests pass (Git Bash, dash, WSL). Not yet seen live: the hook loads only in a new session (PR 9).
- M3 PRs 3–4 done: session start status, session end breadcrumb, compaction instructions and reload; all seen live. Dogfooding needs `aips@aips` enabled for the folder (an untracked `.claude/settings.local.json`).
- Plan §15: the documentation-standard open question now covers documentation as a first-class concern, including data models, a semantic layer, and table and column docs for data projects. Not scheduled yet.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** ideas PR (`docs/m3-ideas-review`): create `docs/ideas/`, move unscheduled work out of plan §15, add an ideas review to milestone planning in `P-milestones`/`P-ideas` (with an ADR), and add the AGENTS.md rule that process decisions made here must scale to the plugin. Then M3 PR 6 (`feat/m3-recovery-wrap`).
