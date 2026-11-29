---
id: P-ideas
title: Ideas parking lot
tier: recommended
summary: One committed file per idea that isn't scheduled yet, pruned when a milestone closes.
skills: []
capabilities: []
requires: []
config: [paths.ideas]
guide: docs/patterns/P-ideas.md
---

## What
Ideas worth keeping but not scheduled go in `paths.ideas` (default `docs/ideas/`), one short file each: the idea, why it might matter, and what would make it worth doing. They're reviewed when a milestone closes: promote into the next milestone, keep, or delete.

## Why
Good ideas that come up mid-task derail the session if acted on and get lost if not. The inbox is for triage within days; ideas need a longer-lived, committed home. One file per idea keeps each one linkable from a milestone doc or ADR and makes deleting one a clean change.

## When you don't need it
Projects with an issue tracker the team already uses for this, or projects with few enough ideas that the inbox and `now.md` cover them.

## Implementation
- One file per idea: `<paths.ideas><slug>.md`. A few lines is enough.
- From the inbox: an item that survives triage but isn't for now becomes an idea file.
- Prune at milestone close (or, without milestones, whenever `now.md`'s next step changes direction). An idea untouched over several milestones is a candidate for deletion.
- Template: the idea file in `catalog/templates/` (M2 PR 4).

```markdown
## Ideas
Unscheduled ideas go in `docs/ideas/`, one file each. Don't act on them mid-task; review them when a milestone closes.
```

## With host capabilities
None needed.

## Signals to add it
- The inbox keeps holding the same "someday" items across sessions.
- The user says "we should do X eventually".
- Usually enabled with `P-milestones`, since milestone close is when ideas get reviewed.
