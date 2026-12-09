---
id: P-ideas
title: Ideas parking lot
tier: recommended
summary: One committed file per idea not yet committed to, reviewed whenever a milestone is planned and pruned when one closes.
skills: [milestone, start]
capabilities: []
requires: []
config: [paths.ideas]
guide: docs/patterns/P-ideas.md
---

## What
An idea is something worth keeping that the project hasn't committed to doing. Each one goes in `paths.ideas` (default `docs/ideas/`), one short file each: the idea, why it might matter, and what would make it worth doing.

Every item of future work is in exactly one of three states, each with one home:

| State | Home |
|---|---|
| **Idea**: not committed | a file in the ideas folder |
| **Committed**: decided, to be done | a milestone: the active milestone doc if it's for now, else its row in the project's plan or roadmap (`P-milestones`) |
| **Open design question** | with the work it blocks: that milestone's doc or plan row |

There is no "committed but unscheduled" bucket. If you can't name a milestone for it, it's still an idea. A design question with no work attached is an idea too.

## Why
Good ideas that come up mid-task derail the session if acted on and get lost if not. The inbox is for triage within days; ideas need a longer-lived, committed home. One file per idea keeps each one linkable from a milestone doc or ADR and makes deleting one a clean change. Keeping committed work out of the ideas folder means the folder answers one question: "what haven't we decided yet?"

## When you don't need it
Projects with an issue tracker the team already uses for this, or projects with few enough ideas that the inbox and `now.md` cover them.

## Implementation
- One file per idea: `<paths.ideas><slug>.md`. A few lines is enough.
- From the inbox: an item that survives triage but isn't committed becomes an idea file. One that is committed goes to its milestone instead.
- **Committing to an idea** moves it to a milestone: add it to that milestone's doc or plan row and delete the idea file. Links to the deleted file elsewhere become plain text naming where it went ("`x.md`, committed to M5 PR 4"), so no doc carries a dead link; the file stays in history.
- **Committing to part of an idea:** move that part to its milestone, trim the idea file to what's left, and add a line saying where the rest went ("At M4 planning, X moved into M4 PR 4"). The file still answers "what haven't we decided?", and a reader can follow the part that left.
- Reviewed at milestone planning, with the rest of the plan (`P-milestones`, the `milestone` skill): for each idea, commit it to this or a later milestone, keep it, or drop it.
- Pruned at milestone close (or, without milestones, whenever `now.md`'s next step changes direction). An idea untouched over several milestones is a candidate for deletion.
- Template: [`templates/idea.md`](../templates/idea.md).

```markdown
## Ideas
Ideas not yet committed to go in `docs/ideas/`, one file each. Committed work goes in a milestone, never here. Don't act on ideas mid-task; review them when a milestone is planned, and prune them when one closes.
```

## With host capabilities
None needed.

## Signals to add it
- The inbox keeps holding the same "someday" items across sessions.
- The user says "we could do X someday".
- Usually enabled with `P-milestones`, since ideas are reviewed at milestone planning and pruned at close.
