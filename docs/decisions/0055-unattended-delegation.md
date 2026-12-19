# 0055. Unattended runs: the maintainer delegates kinds of decisions, and the record shows when to

- Status: Accepted
- Date: 2026-12-19

## Context
In PR 1's loops ([record](../verification/m8-trial-runs.md)) every call the maintainer owns was parked as a Proposed decision record plus a question, including engineering calls the agent could have made (loop 2: how to store imported data). The maintainer (2026-12-19) takes the agent's recommendation "more than 9/10 times, but not quite 10/10". Parking every such call stops a run early ([0053](0053-unattended-items-and-stops.md): nothing independent left) and fills the review with questions that are already answered in practice. Deciding them all would take away the 1 in 10 that matters.

## Decision
1. **Each parked question carries** the agent's recommendation, the options it weighed, what it blocks, and a **kind**. Starting kinds: *engineering* (how to build something within the agreed design), *threshold* (a starting value to tune later), *wording* (names, text, docs), *dependency* (adding a library or tool), *scope* (adding to or dropping from the milestone), *product* (what the product does, or for whom), *cost* (anything that spends money or changes billing). A project can add kinds.
2. **Delegating.** In the review session ([0050](0050-unattended-run-lifecycle.md)), after an answer, the maintainer can say "defer to you on this kind from now on", optionally narrowed ("engineering calls inside the importer"). The review offers it when the record shows the maintainer took the recommendation for every question of a kind, at least five in a row; the maintainer can delegate any time without that.
3. **The record:** `.setup/delegations.md`, committed. One entry per delegation: kind, any narrowing, date, the question it came from, and, when withdrawn, the date. Runs read it; nothing else changes behavior. A doc-map row points to it.
4. **Under a delegation, a run decides** the question itself: it writes the decision record as Accepted with a line saying it was taken under the delegation (kind and date), goes on with the work, and lists it in the morning report. The review session shows these first, and reversing one is a new decision record that supersedes it, as with any other.
5. **Not delegable by default: product, cost and scope.** The maintainer can still delegate one of them, narrowed, by saying so with a reason, which the entry records. Nothing on [0051](0051-unattended-authority.md)'s "never" list is a decision, so no delegation reaches it.
6. **Withdrawing:** in any session, the maintainer says so; the entry gets its date and runs stop using it. Decisions already taken stay until reviewed.
7. **Scope:** delegations apply to unattended runs. An interactive session still asks, since the maintainer is there; whether it should also act on them is left until runs show how delegations hold up.

## Consequences
- A run parks only the calls the maintainer hasn't handed over, so it goes further before running out of independent work, and the review holds fewer questions.
- The questions file keeps each recommendation and answer, which is the evidence for offering a delegation; its format (PR 2's pattern) carries both.
- A wrong delegated decision costs a superseding record and rework on a draft PR, found in the next review; the review shows delegated decisions first for that reason.
- PR 3 builds deciding under a delegation into unattended mode and the offer into the review; the file's template comes with `P-unattended`.
