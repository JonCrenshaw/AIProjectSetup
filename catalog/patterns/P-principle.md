---
id: P-principle
title: Load-bearing principle
tier: core
summary: The one design rule that, if broken, makes the project hard to change later; stated in the instructions file and checked at wrap.
skills: [wrap, adr]
capabilities: []
requires: [P-instructions]
config: []
guide: docs/patterns/P-principle.md
---

## What
A single sentence naming the project's most important design rule, for example "configuration is data, not code" or "the engine never knows about the UI". It sits near the top of the instructions file.

## Why
An agent working one task at a time optimizes locally and will break an architectural rule it was never told about. Projects that named their principle got pushback at the right moments; projects that didn't drifted. It can't be templated, only drawn out by asking (ADR 0006).

## When you don't need it
Throwaway scripts and one-off documents. Even then, a non-code project often has one ("every claim cites a source").

## Implementation
- The setup interview asks: "What's the one design rule that, if broken, makes this hard to change later?" and offers candidates if the user isn't sure.
- One sentence, plus one sentence on how to tell when a change breaks it.
- A change that would break it needs an ADR first.
- The wrap's consistency pass asks whether the change respects it.
- Lands in [`templates/AGENTS.md`](../templates/AGENTS.md).

```markdown
- **Load-bearing principle:** <rule>. *If a change would <symptom>, it's wrong; stop and discuss.*
```

## With host capabilities
None needed.

## Signals to add it
Always. Revisit when the same kind of rework happens twice.
