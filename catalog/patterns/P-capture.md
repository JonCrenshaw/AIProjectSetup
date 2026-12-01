---
id: P-capture
title: Save as you go
tier: core
summary: Decisions, lessons and state changes are written down when they happen, so a missed wrap costs tidiness, not context.
skills: [checkpoint, adr, lesson]
capabilities: [Pre-compaction event]
requires: [P-now, P-adr, P-lessons]
config: []
guide: docs/patterns/P-capture.md
---

## What
A standing rule in the instructions file: when a decision is made, write the ADR (or a stub) now; when a lesson is learned, route it now; when state changes, update `now.md` with one line now. `checkpoint` bundles the state part and is safe to run any time.

## Why
If the wrap is the only save point, every skipped wrap and every summarized conversation loses decisions (ADR 0008). Small writes as you go are cheap; reconstructing a lost decision is not.

## When you don't need it
Never skip it. It's three lines in the instructions file.

## Implementation

```markdown
## While working: save as you go
- A decision is made → write the ADR (or an ADR stub) now.
- A lesson is learned → route it to where the next mistake would happen (the lesson skill).
- The project's state changes → one-line update to `now.md`.
- Writing an explanation → put it where the doc map ([`docs/doc-map.md`](docs/doc-map.md)) says; if no row fits, add one.
```

Keep the writes short. A stub ADR with context and decision is enough until the wrap.

## With host capabilities
- **Pre-compaction event:** run `checkpoint` automatically before the conversation is summarized.
- Fallback: checkpoint at step boundaries.

## Signals to add it
Always.
