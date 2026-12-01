# Now

*Updated: 2026-12-01 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; roadmap-review PR merged (`docs/m3-ideas-review`, ADR 0021), after M3 PR 5 (`feat/m3-merge-guard`; plugin `0.3.0`)

**Milestone:** M3.5 Documentation standard, next: no doc yet (plan §14 row). M3 Claude hooks paused after PR 5 ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)); resumes with PR 6. M2 done.

**In flight:**
- M3 PR 5 done: `PreToolUse` merge guard (`hosts/claude/hooks/merge-guard.sh`). It blocks `gh pr merge` (exit 2) unless `now.md` has a committed change on the branch since it left the base branch. A named PR must be for the checked-out branch, looked up with `gh pr view`. It respects `wrap.merge: false`. 51 hook tests pass (Git Bash, dash, WSL). Not yet seen live: the hook loads only in a new session (PR 9).
- M3 PRs 3–4 done: session start status, session end breadcrumb, compaction instructions and reload; all seen live. Dogfooding needs `aips@aips` enabled for the folder (an untracked `.claude/settings.local.json`).
- ADR 0021: future work has three states (idea → `docs/ideas/`; committed → a milestone doc or plan row; design question → with its work). Milestone planning now starts with a review of the whole remaining roadmap and the ideas folder (`P-milestones`, `P-ideas`). New AGENTS.md rule: process decisions made here also go into the shipped plugin.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** plan M3.5: run the planning review (remaining roadmap and `docs/ideas/`), then write `milestones/m3.5-documentation.md` from the plan §14 row, looking for fundamental problems early.
