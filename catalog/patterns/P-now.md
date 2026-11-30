---
id: P-now
title: Current-state snapshot (now.md)
tier: core
summary: One short file that says where the project is right now, replaced (not appended) and ending in exactly one next step.
skills: [start, checkpoint, wrap]
capabilities: [Session-start event, Post-compaction event]
requires: []
config: [paths.now]
guide: docs/patterns/P-now.md
---

## What
`docs/now.md`: the active branch or PR, milestone, work in flight, what's waiting on the user, and exactly one next concrete step. Dated at the top.

## Why
A fresh or summarized session needs to know where things stand in seconds. Logs and changelogs answer "what happened", not "what now". Appending turns the file into a log; replacing keeps it a snapshot. One next step forces a decision about what matters.

## When you don't need it
Never skip it. Minimal version: date plus next step.

## Implementation
- Default path `docs/now.md`; override with `paths.now` in `.setup/config.yml`.
- **Replace, don't append.** History lives in git, ADRs and milestone logs.
- Updated by `checkpoint` (any time) and `wrap`; read by `start`.
- Template: [`templates/now.md`](../templates/now.md).

```markdown
# Now
*Updated: YYYY-MM-DD*
**Active branch / PR:** ...
**Milestone:** ...
**In flight:** ...
**Blocked / waiting on the user:** ...
**Next concrete step:** <exactly one>
```

## With host capabilities
- **Session-start event:** report how old `now.md` is and whether work happened after it was last updated.
- **Post-compaction event:** reload `now.md` into context.
- Fallback: the instructions file says to read it first, and to reread it if context feels thin.

## Signals to add it
Always.
