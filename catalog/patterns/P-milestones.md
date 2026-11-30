---
id: P-milestones
title: Milestone planning docs
tier: recommended
summary: A short doc per milestone, written before the code, that splits the work into PRs sized to finish in one session.
skills: [start, checkpoint]
capabilities: [Fresh-context subagent]
requires: [P-now]
config: [paths.milestones]
guide: docs/patterns/P-milestones.md
---

## What
Each milestone gets one doc in `paths.milestones` (default `docs/milestones/`): goal, "done when", what's out of scope, a table of PRs each sized for one session, design notes, and a dated log. `now.md` links the active one; `start` reads it and `checkpoint` adds a log line when a step finishes.

## Why
Agent sessions are bounded by context. Work planned as one big push runs out of context halfway and loses its thread; work split into one-session PRs ends every session in a clean state. Writing the doc first surfaces scope questions while they're cheap, and the "out of scope" list stops the agent drifting into the next milestone.

## When you don't need it
Small projects where `now.md`'s single next step is enough, or maintenance-only work with no multi-PR goals. Start without it and add it the first time a goal needs more than two PRs.

## Implementation
- One file per milestone: `<paths.milestones>m<N>-<slug>.md`.
- PRs are sized to finish, wrap included, in one session. A bursty time pattern means smaller PRs.
- The doc changes as the milestone runs: the log records what happened, and scope changes are noted there with the reason.
- Template: [`templates/milestone.md`](../templates/milestone.md).

```markdown
## Milestones
Each milestone has a doc in `docs/milestones/`, written before the code. `now.md` links the active one. Size each PR to finish in one session.
```

## With host capabilities
- **Fresh-context subagent:** review a new milestone doc with a reviewer that hasn't seen the planning conversation, to catch gaps the author can't see.
- Fallback: the user reads the doc before work starts.

## Signals to add it
- A goal needs more than two PRs.
- Sessions often end mid-task or run out of context.
- The user asks "what's left?" and the answer isn't on disk.
