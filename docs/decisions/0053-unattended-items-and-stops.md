# 0053. Unattended runs: what the run works through, and when it stops

- Status: Accepted; partly superseded by [0058](0058-unattended-mode-in-skills.md) (two more stop conditions: git identity, uncommitted work the run didn't make) and [0059](0059-runs-leave-shared-state-to-the-review.md) (a loop doesn't write `now.md` or the milestone log)
- Date: 2026-12-19

## Context
A run needs to know what to work on next and when to stop, with nobody to ask. PR 1's loops ([record](../verification/m8-trial-runs.md)) took the next step from `now.md`, parked the maintainer's calls and moved on, but stacked each branch on the last unmerged one with no rule saying whether it should (finding 10). Loop 3's item was itself a call the maintainer owns, and it parked it rather than build on it. The milestone also asks who checks each limit ([0049](0049-unattended-driver-shape.md): the driver stops the run, never the model) and, from the inbox (2026-12-19), that the user knows before a run roughly how much it can finish, so no one expects a whole project from one night.

## Decision
**The work list is what already exists:** the brief's items, in order, read with `now.md` and the active milestone's PR table. No new status column or feature file (design question 3); a loop marks progress the way an interactive session does (`now.md`, the milestone log, the PR).

**Picking the next item** (each loop's `start`): the first item in the brief's order that doesn't depend on an open question, including a decision record still marked Proposed.

It may start from the main branch or **stack** on an unmerged branch of this run, however long the chain: what makes stacking risky is building on a call the maintainer hasn't made, and the first rule already excludes that. A stacked item says what it's stacked on in `now.md` and its PR. A **stacking limit** (at most N unmerged branches in one chain) exists for users who want shorter chains to review; it's off by default (maintainer, 2026-12-19: a default of 2 would make a run barely more productive than ordinary sessions).

**Stop conditions, and who checks each:**

| Condition | Checked by | Default |
|---|---|---|
| Loops run | driver | from the brief |
| End time | driver, before each loop | from the brief |
| Usage windows used, or a reset past the end time or more than a day away | driver, at a usage limit | from the brief |
| Budget: the loops' estimated cost (each loop also capped with `--max-budget-usd`) | driver | from the brief; needed with an API key |
| A loop failed (`is_error`, or no result) twice in a row | driver | 2 |
| Gates fail twice on the same item | the wrap records it in the loop's report entry; the driver ends the run (a broken environment wastes every later loop) | 2 |
| Nothing independent left: every remaining item depends on an open question (or is past the stacking limit, if set) | the loop's `start`, which writes it as the stop reason instead of inventing work | — |
| Open questions past the limit: the maintainer's review is now the bottleneck | the loop's `start` | 10 |
| The brief's items are done | the loop's `start` | — |

A loop that finds a stop condition writes it to its morning-report entry and ends without starting new work; the driver reads the entry and ends the run. The morning report names the condition that ended it.

**Before the run** (the setup session, [0050](0050-unattended-run-lifecycle.md)), the agent estimates how many items the run can finish: from how the items depend on each other and on questions they're likely to raise (an item whose design is still open will park, and the items after it that need it wait), the end time and windows, and a stacking limit if one is set. It shows the estimate with the limit most likely to end the run, so the user can change the brief or the limits first. It's a step of the setup, not a skill of its own.

## Consequences
- A run can build a long chain, but never on a call the maintainer hasn't made: the independence rule and the questions limit bound that, and the review session ([0050](0050-unattended-run-lifecycle.md)) clears it before the next run.
- A long chain is reviewed in order, and rejecting an early PR means reworking the ones above it; the morning report shows each chain so the review can start at its base.
- Every limit the driver checks is something it can read (the clock, loop results, the limit error, the report entries); the ones only a model can judge (independence, questions) are the loop's, and only stop the run.
- The defaults (no stacking limit, questions 10, failures 2) are starting values; config keys in PR 3, tuned from the overnight runs.
- PR 3 builds the picking rule and the loop-side checks into `start` and the wrap; PR 4 builds the driver's.
