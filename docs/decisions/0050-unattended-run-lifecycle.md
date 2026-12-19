# 0050. Unattended runs: a setup session before, a review session after

- Status: Accepted
- Date: 2026-12-19

## Context
[0049](0049-unattended-driver-shape.md) makes a run a series of headless loops started by a script. The maintainer (2026-12-19, on 0049) prefers to work in the desktop app, above all for open questions, which are often worth discussing rather than answering in a file. Unattended work also leaves threads: parked questions, proposed decision records, draft PRs, decisions taken under a delegation. A new run started over those builds proposals on proposals, the same risk [0053](0053-unattended-items-and-stops.md)'s stacking and open-questions limits guard within a run.

## Decision
A run has three parts. The first and last are ordinary interactive sessions, in whatever UI the user works in.

1. **Setup session.** The user and the agent write the brief and run the checks before a run: the permissions the work needs ([0052](0052-unattended-permissions.md)), the cost notice and checks ([0054](0054-unattended-costs.md)), the git identity the run commits as (set in the project's own config; a no-reply address if the repo is public), the CLI's own sign-in, and an estimate of how many items the run can finish before a stop condition. It ends by starting the driver (in a terminal the app provides, or by giving the user the command). The session spends nothing while the run goes.
2. **The run** (0049).
3. **Review session.** `start` sees a finished run that hasn't been reviewed and proposes the review as the session's goal:
   - the morning report: what got done, why the run stopped, what it cost;
   - decisions taken under a delegation, listed first so any can be reversed;
   - the questions, one at a time, each with the agent's recommendation and kind, discussed as needed; each answer filed (a proposed decision record accepted or rejected, a milestone line, `now.md`) and, where the user says so, a kind delegated ([0055](0055-unattended-delegation.md)); answers already written in the questions file are filed the same way;
   - the draft PRs in stack order: rework, merge through the wrap, or close;
   - process feedback on the run and the brief;
   - close-out: the run is marked reviewed (or closed out without a full review, by the user's choice, with the date), and anything still open is either carried into the next brief or parked, by the user's choice.

**No new run while the last one is unreviewed.** The setup session checks for it and says what is still open before going on.

The review is a mode of `start`, not a skill of its own (a skill waits until the need comes up twice).

## Consequences
- Discussion happens where the user works; the questions file stays the record, not the only interface.
- A run can't start on top of unreviewed work, so proposals can't pile up faster than the maintainer reviews them, across runs as well as within one.
- PR 2's pattern and brief template describe the three parts and where "reviewed" is recorded; PR 3 builds the review mode into `start` and the gate into the setup; PR 4's driver writes what the review reads (run log, end-of-run summary).
- A run left unreviewed blocks the next one until the user reviews it or explicitly closes it out.
