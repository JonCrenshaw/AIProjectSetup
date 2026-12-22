# 0058. Unattended mode in the skills: three files beside `start`, and the report as the run's memory

- Status: Accepted; partly superseded by [0059](0059-runs-leave-shared-state-to-the-review.md) (loops don't write `now.md`; record numbers count unmerged branches in any session)
- Date: 2026-12-22
- Partly supersedes: [0053](0053-unattended-items-and-stops.md) (its table of stop conditions: two more, below)
- Builds on: [0050](0050-unattended-run-lifecycle.md), [0051](0051-unattended-authority.md), [0055](0055-unattended-delegation.md)

## Context
ADRs 0049–0055 decided what an unattended run does. Building it into `start`, `checkpoint`, `wrap` and `adr` (M8 PR 3) left questions they don't settle:
1. How does a skill know it's in a run?
2. Where do the setup session, the loop's rules and the review live, when 0050 rules out a skill of their own and `start` is already long?
3. Each loop rewrites `now.md` on its own branch. A loop that starts from the main branch sees none of the earlier loops' state. What tells it which items are done?
4. How does a loop tell a finished predecessor from one that was cut off?
5. 0053 lets an item start from the main branch or stack. Which one, when both would work?
6. Two branches from the main branch would both take the next decision-record number.

## Decision
1. **The prompt says so:** `unattended run: <path to brief.md>`. Nothing else turns the mode on: no config key or environment variable, so an interactive session can't be in it by accident.
2. **Supporting files beside `start`:** `run-setup.md`, `run-loop.md` and `run-review.md`, each read only in its own kind of session. `run-loop.md` holds the rules every skill follows in a loop. `checkpoint`, `wrap` and `adr` say only what differs for them.
3. **The run's report is its memory.** It is outside version control, so every branch sees the same copy. A loop reads which items are done, parked or failed from its entries, and the brief wins over `now.md` about what's next.
4. **An entry is opened before the work and completed by the wrap.** One still marked `started` when the next loop begins was cut off: that loop takes the same item on the same branch, uncommitted work included. Uncommitted changes no entry accounts for stop the run.
5. **From the main branch unless the item needs an unmerged branch's work.** Shorter chains are easier to review and cheaper to reject. The cost is a conflict in `now.md` as each PR merges, which the review settles.
6. **Record numbers** are taken after the highest on the main branch and on every unmerged branch of the run.
7. **Stacked PRs** are opened against the branch they stack on, so each shows only its own change. The review points the next one at the main branch before the base merges.
8. **A gate failure ends the loop, not the wrap:** the loop fixes what its own work broke; if a gate still fails, the work goes to a draft PR that names the failure, and the next loop takes the item again. A commit the project's own checks refuse counts toward the same limit. A run never changes a gate or a test to get past one.
9. **Two more stop conditions,** both written by the loop: uncommitted work the run didn't make (point 4), and a git identity that differs from the brief's, checked before any work. Loops also check `gates failing` themselves, so a run started by hand stops there too.
10. **Config keys** (`unattended.*`) are starting values for the brief. The run and the driver read only the brief, so a run can't change its own limits by editing the project.
11. **A decision record can be `Rejected`,** for a proposal the maintainer turns down in the review.

Rejected: a separate `unattended` skill (0050); the rules repeated in each skill (four copies would drift); committing the report (every stacked branch would conflict over it).

## Consequences
- An ordinary session loads a few extra lines and none of the run's rules.
- The run lives on one machine and in one working folder. The user shouldn't work in that folder until it ends.
- If the report is lost, the run can't continue: the branches and draft PRs survive, but nothing says which items are done.
- Until the driver exists, the setup session writes the run's settings file, so a run started by hand still has its deny rules (0052).
- The driver (M8 PR 4) passes this prompt, reads each entry's stop condition, and adds the summary and each loop's cost.
