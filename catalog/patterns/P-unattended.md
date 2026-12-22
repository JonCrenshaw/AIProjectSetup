---
id: P-unattended
title: Unattended runs
tier: optional
summary: One brief, agreed in a setup session, drives many loops of start → work → wrap with no one at the keyboard; the run ends at draft PRs and a morning report, which a review session closes out before the next run.
skills: [start, checkpoint, wrap, adr]
capabilities: [Unattended loop, Permission model, Pre-command guard]
requires: [P-now, P-wrap, P-adr, P-milestones]
config: [unattended.questions_limit, unattended.stacking_limit, unattended.gate_failures, unattended.failed_loops, unattended.cost_notice]
guide: docs/patterns/P-unattended.md
---

## What
A run hands the project to the agent for hours with one written brief. A driver starts a fresh non-interactive session per loop; each loop takes the next item, works on it, and wraps it as far as a draft PR. Calls the maintainer owns are parked as questions with a recommendation, unless the maintainer delegated that kind of call. A setup session comes before the run and a review session after it, both ordinary interactive sessions.

## Why
Overnight is most of the day. Without written rules a headless session turns every ask into its own call: in the plugin's first trial loops it committed without a yes, skipped the wrap's offers, stacked each branch on the last, and committed under the machine's global identity. The brief fixes what the run may do before it starts; the review keeps proposals from piling up faster than the maintainer reads them. Decisions: ADRs 0049 (driver shape), 0050 (lifecycle), 0051 (authority), 0052 (permissions), 0053 (items and stops), 0054 (costs), 0055 (delegation), 0058 (the skills), 0059 (shared state files).

## When you don't need it
Projects worked in short interactive sessions, projects whose items mostly need the maintainer's calls (a run would park them all and stop), and hosts without an unattended-loop capability.

## Implementation
- **Lifecycle** (ADR 0050). *Setup session:* write the brief from [`brief.md`](../templates/brief.md), run the checks before a run, show the cost notice, estimate how many items will finish and which limit will end the run, then start the driver. *The run.* *Review session:* `start` sees an unreviewed run report and proposes the review: the report, delegated decisions first, then each question discussed and filed, the draft PRs in stack order, feedback on the run, and close-out. No new run while the last one is unreviewed.
- **Authority** (ADR 0051). The brief is the yes for the run's own branches, commits, pushes and draft PRs, and nothing else; merging only if a merge mode is on. Offers the wrap would make are listed in the report, not taken. Commits carry an `Unattended-run: <run id>` trailer.
- **Permissions** (ADR 0052). The setup session proposes exact allow rules for the commands the items need; each goes in the run's own settings file, or the project's allowlist with a yes. The run's settings file, generated per run and never shipped, holds those, deny rules for everything the brief rules out, and denies rather than prompts. The sandbox is recommended where the host has one, not required.
- **Items and stops** (ADR 0053). The next item is the first in the brief's order that doesn't depend on an open question or a Proposed decision; it may stack on the run's unmerged branches, saying so in its report entry and PR (an optional stacking limit, off by default). The driver checks what it can read (loops, end time, usage windows, budget, failed loops, gates failing twice); a loop checks the rest (nothing independent left, the questions limit, items done, a git identity that isn't the brief's, uncommitted work the run didn't make, and gates failing again) and writes it as the stop reason.
- **Costs** (ADR 0054). A notice before each run (can be turned off for later runs); checks that always run: the sign-in method the brief chose, no credential that would take priority, never a mode that skips the plugin, and the usage-credits answer recorded in the brief.
- **Delegation** (ADR 0055). Each question has a kind and a recommendation. Kinds the maintainer delegated, recorded in `.setup/delegations.md` ([template](../templates/delegations.md)), are decided by the run as records marked as taken under the delegation, and reported. Product, cost and scope aren't delegable by default. The review offers a delegation from every earlier run's questions file on the machine (five matching answers in a row for a kind), and the first delegation adds a doc-map row for the file.
- **Run records**, per run in `.setup/local/runs/<run id>/` (gitignored; the review happens on the machine that ran it): `brief.md`, `questions.md` ([template](../templates/questions.md)), `report.md` ([template](../templates/run-report.md)), and the driver's log. What lands in the repository goes through the work branches: the work and its decision records. Questions carried into the next brief count toward its questions limit.
- **Shared state files** (ADR 0059). Loops don't write `now.md`, the milestone doc or the feedback log, which every branch would rewrite. A loop's state goes in its report entry and PR body; the review writes those files, one branch at a time, as each lands.
- **In the skills** (ADR 0058). `start` tells a loop from any other session by its prompt (`unattended run: <path to brief.md>`) and follows its supporting files: [`run-setup.md`](../../skills/start/run-setup.md), [`run-loop.md`](../../skills/start/run-loop.md), [`run-review.md`](../../skills/start/run-review.md). The report is the run's memory across branches: each loop opens its entry before working, so the next can tell a cut-off loop from a finished one. A loop branches from the main branch unless its item needs a branch of this run.

## With host capabilities
- **Unattended loop:** the host adapter's driver starts each loop, passes the run's settings file and caps, reads each loop's result, and checks the driver's stop conditions. Fallback: none; without it the pattern isn't offered.
- **Permission model:** allow and deny rules for the run. Fallback: the brief's limits alone, stated as limits; the setup session says the run has no enforcement.
- **Pre-command guard:** the merge guard holds in a run as in any session.

## Signals to add it
- The project's next items are written down well enough that a session with no memory of the planning could do them.
- The maintainer accepts the agent's recommendation on most calls of some kind.
- Sessions end with the next item clear and only time stopping it.
