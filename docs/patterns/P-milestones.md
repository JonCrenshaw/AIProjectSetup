---
title: Milestone planning docs
parent: Patterns
nav_order: 14
---

# Milestone planning docs (`P-milestones`)

*Tier: recommended · Pattern file: [`catalog/patterns/P-milestones.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-milestones.md) · Skills: [`milestone`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/milestone/SKILL.md), [`start`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/start/SKILL.md), [`checkpoint`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/checkpoint/SKILL.md), [`wrap`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/wrap/SKILL.md)*

A short doc for each milestone, written before the work starts, that splits the work into pull requests small enough to finish in one session. The `milestone` skill plans each one from a review of everything still ahead, and closes it with a check of the whole project.

## What it is

Each milestone has one doc in `docs/milestones/` (`paths.milestones`), named like `m3-import.md`. It has:

- **Goal** and **done when**: what the milestone is for, and what you can see once it's finished.
- **Out of scope**: what it won't do, and where each of those things goes instead.
- **A table of PRs**, each sized to finish, wrap included, in one session, each with its own done-when. A row also says whether its done-when can be checked before the merge or only after (some things only show on the main branch or after a release).
- **Design notes** and a **dated log**: what happened, and any change of scope with its reason.

`now.md` links the active milestone, `start` reads it, and `checkpoint` adds a log line when a step finishes. Later milestones that have no doc yet are rows in the project's plan or roadmap.

The [`milestone`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/milestone/SKILL.md) skill has two modes ([ADR 0034](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0034-milestone-skill-retires-milestone-review.md)):

- **Plan**, before the doc is written. It reads the whole remaining roadmap, every idea file, the last milestone's close and any unsent process feedback about planning. Then it goes through each question with you: is everything in this milestone's row still wanted? Does anything later belong here, or need to come first? Has the last milestone made a later row wrong? Is any future work owned by no milestone? What happens to each idea? It writes the doc with the outcome in the first log line, and where the tool can run a fresh-context reviewer, it gives that reviewer the doc to find gaps.
- **Close**, in the milestone's own last PR, after the one that proves its done-when. It checks the whole doc map, not only what the last PR touched, and prunes the ideas. It checks the instructions file is still under its size budget, and asks which skills nobody chose to run and what multi-step work was done from memory more than once (a candidate for a skill or a script). It logs the milestone's friction with the process as feedback. The outcome goes in the last log line, with a "for planning" clause for the next plan.

Every change either mode proposes is yours to accept. The skill writes docs only; the wrap commits them.

## Why

An agent session has a fixed amount of room. Work planned as one big push runs out of room halfway and loses its thread. Work split into one-session PRs ends every session in a state that's merged, or clearly not started. Writing the doc first brings up scope questions while they're cheap to answer. The out-of-scope list keeps the agent from drifting into the next milestone because it seemed related.

The review at planning is what keeps a long roadmap honest. Plans written months ago go stale quietly: a later milestone depends on something that was dropped, or an idea parked twice is now the obvious next step. Reading the whole roadmap at each planning, not just the next row, catches that while it's cheap to fix ([ADR 0021](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0021-three-states-for-future-work.md)). The close catches what no single PR's wrap can see: docs that drifted across several changes, a skill nobody uses, a checklist that should have become a skill.

Both run from a skill because, run from a pattern file or from memory, a step could be skipped or its outcome left unrecorded, and in this plugin's own repository it was, more than once ([ADR 0034](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0034-milestone-skill-retires-milestone-review.md)).

### In a session

*Without it:* you ask the agent to "add CSV import". It designs the parser, the mapping screen, error reporting and a progress bar in one go. The session runs out of room with the parser half-tested and the screen half-built, and the next session has to work out which half is which.

*With it:* planning turns "CSV import" into four PRs (parser with tests, mapping screen, error report, progress bar), notes that Excel import is out of scope, and pulls in the parked progress-bar idea. Each session finishes one row. When the last row merges, the close finds the user guide says Excel import works, though Excel was out of scope. The guide gets fixed in the close PR.

## When you don't need it

Small projects where `now.md`'s single next step is enough, or maintenance work with no goal that spans several PRs. Start without it, and add it the first time a goal needs more than two PRs.

## Start small

Before a goal that needs several sessions, write one page: the goal, what done looks like, what's out of scope, and a numbered list of pieces that each fit in a session. Put a dated line under it each time a piece finishes. When the last one is done, read the project's docs once to check they still match.

## Related

- [`P-now`](P-now.md): links the active milestone and holds its next step.
- [`P-ideas`](P-ideas.md): reviewed at planning, pruned at close.
- [`P-docs`](P-docs.md): the whole-map pass at close.
- [`P-feedback`](P-feedback.md): the close logs the milestone's process friction.
- [`P-instructions`](P-instructions.md): its size is checked at close.
- [`P-wrap`](P-wrap.md): the close runs in the wrap of the milestone's last PR.
- ADRs: [0021](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0021-three-states-for-future-work.md) (three states for future work), [0034](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0034-milestone-skill-retires-milestone-review.md) (the `milestone` skill).
