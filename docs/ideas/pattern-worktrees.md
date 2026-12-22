# Build the parallel-session hygiene pattern (`P-worktrees`)

*Parked: 2026-12-01 (M3.5 planning review: listed in plan §5, owned by no milestone). Not committed to.*

**Idea:** An optional pattern for projects that run several agent sessions at once in separate worktrees: clean up leftover worktrees and branches. (Keeping two sessions from conflicting over `now.md` was committed on 2026-12-22: M11 in [`plan.md`](../plan.md) §14.)

**Why it might matter:** Parallel sessions leave stale worktrees behind.

**Worth doing when:** a project regularly runs parallel sessions and leftovers start to pile up.

**Update ([practices review 2026-12-09](../verification/practices-review-2026-12-09.md)):** Codex's own best-practices guide now advises against running live tasks on the same files without git worktrees. Vendor support for the practice, not a trigger: keep the trigger as it is.

**Update ([practices review 2026-12-14](../verification/practices-review-2026-12-14.md), practice reading):** martinfowler.com's "An Accidental Blackboard" (2026-09-02) describes agents coordinating through plans committed to the repo. That fits here and M8 (`P-unattended`).
