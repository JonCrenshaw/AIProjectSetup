# Build the parallel-session hygiene pattern (`P-worktrees`)

*Parked: 2026-12-01 (M3.5 planning review: listed in plan §5, owned by no milestone). Not committed to.*

**Idea:** An optional pattern for projects that run several agent sessions at once in separate worktrees: clean up leftover worktrees and branches, and keep `now.md` from being edited by two sessions at once.

**Why it might matter:** Parallel sessions leave stale worktrees behind, and two sessions updating the same state file conflict.

**Worth doing when:** a project regularly runs parallel sessions and leftovers start to pile up.
