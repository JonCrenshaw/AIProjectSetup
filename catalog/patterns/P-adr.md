---
id: P-adr
title: Decision records
tier: core
summary: Each non-trivial decision gets a short numbered record; records are append-only and superseded, never rewritten.
skills: [adr]
capabilities: [Fresh-context subagent]
requires: []
config: [paths.decisions]
guide: docs/patterns/P-adr.md
---

## What
`docs/decisions/NNNN-slug.md`: context, decision, consequences. Numbered in order, counting records on unmerged branches. To change a decision, write a new record that supersedes the old one and update the old one's status line.

## Why
Months later, "why is it like this?" has no answer in the code, and agents will undo a deliberate choice they don't know about. Rewriting old records hides how the thinking changed; superseding keeps the trail.

## When you don't need it
Projects with almost no design choices (a single document, a short script). Minimal version: a decisions line in `now.md`.

## Implementation
- Default folder `docs/decisions/`; override with `paths.decisions`.
- Needs a record: anything that changes behavior users rely on, a new dependency or service, a change to the load-bearing principle, anything you'd have to explain twice.
- A stub (context + decision) written during work is fine; the wrap fills in consequences.
- **Lists in a record are rules.** When a change adds to a list an earlier record states (the commands it may use, the keys it reads, what each part does), mark that record partly superseded in the same change. Otherwise it keeps reading as the contract after it's wrong. The wrap's consistency pass checks this.
- Template: [`templates/decisions-README.md`](../templates/decisions-README.md), written as the folder's README; the `adr` skill reads the format from it.

```markdown
# NNNN. Title

- Status: Accepted | Proposed | Rejected | Superseded by NNNN
- Date: YYYY-MM-DD

## Context
## Decision
## Consequences
```

## With host capabilities
- **Fresh-context subagent:** review a new record for missing alternatives before accepting it.

## Signals to add it
Always, unless the project has no design choices.
