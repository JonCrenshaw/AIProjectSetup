# 0059. A run's loops leave `now.md`, the milestone doc and the feedback log to the review

- Status: Accepted
- Date: 2026-12-22
- Partly supersedes: [0053](0053-unattended-items-and-stops.md) (a loop marks its progress in `now.md` and the milestone log), [0058](0058-unattended-mode-in-skills.md) (point 5: the review settles a `now.md` conflict at each merge; point 6: record numbers in a run only)
- Builds on: [0050](0050-unattended-run-lifecycle.md), [0051](0051-unattended-authority.md)

## Context
Each loop rewrote `now.md` and added a milestone log line on its own branch. So every pair of a run's branches conflicts there, stacked or not, since a squash merge drops the shared history. The first review session ([record](../verification/m8-trial-runs.md#the-review-session-on-0110)) hit it: all of `now.md` conflicted as one block, and settling it took someone who already knew which version was true. The feedback log has the same problem, since every branch appends at its end.

The loops don't need those files. The report already tells them what earlier loops did (0058). The user doesn't read them on a work branch either: they read the report and the PRs.

The same session found gaps in the review's steps: when an answer is filed, which commits it may make, and how to tell that a run is over.

Options for the files:
- **The review writes them** (chosen).
- **One branch for the whole run.** No conflicts, but no PR could be merged or rejected alone.
- **A merge rule for the files** (keep one side, or both). Git would settle the conflict without knowing which version is true.
- **A state file per branch.** That may be M11's answer for every project; a run already has its report.

## Decision
1. **A loop doesn't edit `now.md`, the milestone doc or the feedback log,** whatever the project's instructions file says about updating them. If an item is itself a change to one of them, it makes only that change.
2. **What it would have written goes in two places:** its report entry (what's left, a failed gate, what it's stacked on, process feedback) and the PR body (or the commit message with no PR), which survives if the report is lost.
3. **The review writes them, one branch at a time, as each lands:** bring the main branch in, make the changes, then the wrap's checkpoint writes `now.md` and the log line. Never on a branch whose turn hasn't come, and never on a second branch while the first is still open. This also gives the merge guard the `now.md` change it looks for. Feedback entries go on the review's own branch, which lands last.
4. **An answer is written in `questions.md` at once, and in tracked files only when its branch is up.** An answered question with an empty `Filed as` is one still to file, so a review that stops halfway can be resumed.
5. **Bringing the main branch into a run's branch is the first step of that PR's wrap.** The user's choice to rework or merge the PR is the yes for that one merge commit, and the review says so when it asks. Every other commit waits for the wrap's own yes.
6. **A run is over when its last entry names a stop condition,** or when the brief's loop limit is used up and the last entry is closed, even if nobody wrote the summary. Otherwise the review asks.
7. **Record numbers** are taken after the highest on every unmerged branch, in any session, not only in a run. If two still clash, the one that isn't merged yet is renumbered.

## Consequences
- A PR that can't merge at once (a required review, a failing check) holds up the rest of the review, unless its `now.md` change is taken back out.
- A run's branches conflict only where their work overlaps. The setup session looks for items that change the same code and joins them, makes one depend on the other, or tells the user what to expect. Stacking helps the second build on the first, but a squash merge can still make them conflict.
- `now.md` on a run's branch describes the state before the run until that branch lands. Someone reading the branch alone needs the PR body.
- The review writes a little more, at the point where someone knows what's true.
- A PR from a run that the user merges by hand, outside the review, leaves `now.md` behind. The merge guard stops the agent from doing that, not the user; `start`'s staleness check catches it.
- Who writes `now.md` in an ordinary session, or with several people, is M11's question. This settles runs only.
