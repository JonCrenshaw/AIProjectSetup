# Build the milestone-close review pattern (`P-milestone-review`)

*Parked: 2026-12-01 (M3.5 planning review: listed in plan §5, owned by no milestone). Not committed to.*

**Idea:** An optional pattern, run when a milestone closes: check the instructions file against its size budget, look for skills nobody used, and look for **skill candidates**, meaning multi-step work the agent keeps doing from memory that a skill would make repeatable. It would also be where ideas are pruned at close (`P-ideas`).

**Why it might matter:** Nothing in the plugin looks for skill candidates today. The `lesson` skill notes one only when someone files a lesson about it. Example: at M3.5 planning, the planning review ran from the `P-milestones` file because no skill runs it ([`idea-intake-and-flagging.md`](idea-intake-and-flagging.md)), and that was spotted only by chance.

**Overlap:** the stale-doc pass at milestone close belongs to `P-docs` ([ADR 0022](../decisions/0022-doc-map-core-pattern.md)), so it's no longer part of this idea.

**Worth doing when:** a milestone closes and its cleanup is done from memory, or a second skill candidate is spotted by chance. M5 planning is the next chance to decide. (At M4 planning, the feedback summary at close moved into M4 PR 4, as plan §10's capture source; the rest stayed here.)

**Evidence:**
- 2026-12-05, M4 close: the close ran from the `P-milestones` steps and a list in `now.md`, with no skill. The doc map pass had to go back to the milestone log to find notes earlier PRs had left for it (an ADR's lists out of date, a plan line about a hook that doesn't exist). The trigger above is met; decide at M5 planning.
