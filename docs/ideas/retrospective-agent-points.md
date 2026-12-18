# Log the agent's own unclear points in a setup retrospective

*Parked: 2026-12-18 (M6 close, finding 7 of PR 12.5's live checks: [record](../verification/m6-retrofit.md#pr-125s-live-checks-retrofit-090-on-two-throwaway-projects)). Not committed to.*

**Idea:** `new-project` step 11 and `retrofit` step 8 log only the points the user raises. When the user has nothing to add, what the agent itself found unclear in the skill (both trial runs listed seven to nine such points) goes nowhere. Offer those points as feedback entries too, each shown to the user and logged only on a yes.

**Why it might matter:** the agent following a skill is the first to hit its gaps, and the user often can't see them. In the trial runs, those lists were the most useful output.

**Why not now:** the rule that entries come from the user's own answers keeps project details and the agent's guesses out of a log that may be sent publicly (`P-feedback`). Changing it touches `new-project`, `retrofit`, `wrap` and `P-feedback` together.

**Worth doing when:** a real retrofit or setup ends with the agent's points lost again, or the next planning review of feedback handling.
