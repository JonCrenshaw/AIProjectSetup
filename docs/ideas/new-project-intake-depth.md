# Ask for more at the start of a new project

*Parked: 2026-12-11 (maintainer note, triaged at M6 PR 6's start). Not committed to.*

**Idea:** Earlier project setups, done by hand, took more instruction up front than `new-project`'s interview now asks for. Give guidelines on what a good opening prompt holds, and add deeper follow-up questions so the details a project needs get worked out before work starts.

**Why it might matter:** a short interview lets the user skip thinking the whole project through. The opening instructions carry the most weight in runs nobody watches (M8, `P-unattended`), where no one is there to fill a gap mid-run.

**Worth doing when:** M6 PR 9 decides which interview questions `retrofit` reuses (look at the questions then), or M8 planning, whichever comes first.

**Update (M6 PR 9, 2026-12-15):** looked at for its first trigger. [ADR 0044](../decisions/0044-retrofit-design.md) has `retrofit` reuse `new-project`'s steps by reference and ask fewer questions, not more, so a deeper interview doesn't belong there. Trigger left: M8 planning.

**Related ([practices review 2026-12-14](../verification/practices-review-2026-12-14.md), practice reading):** the Radar (Vol. 35) puts "grilling", where the agent interviews you about a plan before acting, in Trial; Codex's best-practices guide shapes a prompt as goal, context, constraints and done-when. Both are shapes a deeper interview could take.
