---
id: P-milestones
title: Milestone planning docs
tier: recommended
summary: A short doc per milestone, written before the work starts, that splits the work into PRs sized to finish in one session.
skills: [milestone, start, checkpoint, wrap]
capabilities: [Fresh-context subagent, Transcript access]
requires: [P-now]
config: [paths.milestones, paths.ideas, paths.now, paths.doc_map, feedback.mode, paths.feedback]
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
- Later milestones that have no doc yet live as rows in the project's plan or roadmap: goal, rough contents, and any committed items and design questions assigned to them. Committed work always sits in exactly one milestone (`P-ideas` has the three states).
- **The `milestone` skill** runs both the planning review and the close from steps (ADR 0034): `plan` mode before a doc is written, `close` mode in the wrap of the last PR.
- **Planning review, before writing the doc.** Read the whole remaining roadmap, the ideas folder and any unsent feedback entries about planning (`P-milestones`, `P-ideas`), then decide with the user:
  - **This milestone's row:** is each committed item and design question still wanted here?
  - **Later rows:** does anything belong in this milestone now, or need to come first? Has what the last milestone taught made a later row wrong, mis-ordered or redundant? Fix those rows now.
  - **Nothing orphaned:** every committed item is in exactly one milestone, and every design question sits with the work it blocks. Look wherever the plan or roadmap lists future work, not only at milestone rows: tables of things still to build, open questions, risks whose mitigation is still to be built.
  - **Ideas:** commit each one (or part of one) to a milestone, keep it, or drop it.
  Record the outcome in the doc's first log line ("doc written. Planning review: …"), so a reader can see what was considered.
- **Milestone close**, in the wrap of the milestone's last PR:
  - **Docs:** one pass over the whole doc map (`P-docs`), not only the rows that PR touched. Is each home still true? Are any docs dead? Is a planned home that's still unwritten still wanted?
  - **Ideas:** prune the ideas folder, if there is one (`P-ideas`).
  - **Instructions file:** still under its size budget (`P-instructions`)? If the host adapter names an instructions audit, suggest running it.
  - **Skills:** any the project uses that nobody ran this milestone by choice? Any **skill candidates**: multi-step work done from memory more than once?
  - **Process feedback:** look back over the whole milestone for friction with the plugin's process and add what isn't logged yet to the feedback log (`P-feedback`), one entry per item. Skip in `feedback.mode: never`.
  Record the outcome in the doc's last log line.
- PRs are sized to finish, wrap included, in one session. A bursty time pattern means smaller PRs.
- **The close is its own PR**, after the one that proves the milestone's done-when. Leftover small items go in earlier PRs or the close, not the done-when PR.
- **Each done-when can be seen, and when.** For each PR's done-when, ask whether it can be checked on the branch. Some can't: a platform may serve a file only from the default branch, or the check needs a release. Then the row says the check runs after the merge and where its result is recorded (the doc's log, `now.md`), so the wrap doesn't have to invent that.
- The doc changes as the milestone runs: the log records what happened, and scope changes are noted there with the reason.
- Template: [`templates/milestone.md`](../templates/milestone.md).

```markdown
## Milestones
Each milestone has a doc in `docs/milestones/`, written before the work starts, after a review of the remaining roadmap and the ideas folder, if any (still wanted? pull forward? later rows still right? any future work the plan lists that no milestone owns?). For each PR, say whether its done-when can be seen before the merge. When one closes, check the whole doc map, prune the ideas, check this file's size, look for unused skills and skill candidates, and log the milestone's process feedback. The `milestone` skill runs both. Later milestones are rows in the plan or roadmap the doc map names until their doc is written. `now.md` links the active one. Size each PR to finish in one session.
```

## With host capabilities
- **Fresh-context subagent:** review a new milestone doc with a reviewer that hasn't seen the planning conversation, to catch gaps the author can't see; at close, run the doc map pass. Fallback: the user reads the doc before work starts; the agent does the pass itself.
- **Transcript access:** at close, the milestone's transcripts show which skills ran and what was done from memory. Fallback: the milestone log and the user.

## Signals to add it
- A goal needs more than two PRs.
- Sessions often end mid-task or run out of context.
- The user asks "what's left?" and the answer isn't on disk.
