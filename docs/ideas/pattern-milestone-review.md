# Build the milestone-close review pattern (`P-milestone-review`)

*Parked: 2026-12-01 (M3.5 planning review: listed in plan §5, owned by no milestone). Not committed to.*

**Idea:** An optional pattern, run when a milestone closes: check for stale docs, check the instructions file against its size budget, look for skills nobody used, and look for **skill candidates**, meaning multi-step work the agent keeps doing from memory that a skill would make repeatable. It would also be where ideas are pruned at close (`P-ideas`).

**Why it might matter:** Nothing in the plugin looks for skill candidates today. The `lesson` skill notes one only when someone files a lesson about it. Example: at M3.5 planning, the planning review ran from the `P-milestones` file because no skill runs it ([`idea-intake-and-flagging.md`](idea-intake-and-flagging.md)), and that was spotted only by chance.

**Overlap:** M3.5 design question 3 ([`m3.5-documentation.md`](../milestones/m3.5-documentation.md)) asks whether a stale-doc pass at milestone close belongs in `P-docs`. If it does, drop the stale-doc audit from this idea.

**Worth doing when:** a milestone closes and its cleanup is done from memory, or a second skill candidate is spotted by chance. M4 planning is the first chance to decide.
