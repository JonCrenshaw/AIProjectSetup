---
id: P-lessons
title: Lessons go where the mistake would happen
tier: core
summary: A lesson that clears the bar is routed to a test, skill, code comment or rule where it will be seen next time, never to a passive lessons file.
skills: [lesson]
capabilities: []
requires: []
config: []
guide: docs/patterns/P-lessons.md
---

## What
When something costs real time, the agent checks it against a bar and proposes where it should live so the next attempt runs into it: enforced by a check, written into the relevant skill, placed next to the code it concerns, or (rarely) added to the instructions file.

## Why
Lessons files grow long and aren't read at the moment they'd help (ADR 0010). A failing test or a line in the skill you're running can't be missed.

## When you don't need it
Never skip it. It replaces a lessons file; it doesn't add one.

## Implementation
**The bar:** record a lesson only if it (a) cost real time or caused a bug, (b) is likely to happen again, and (c) isn't already obvious from the code or docs.

**Routing, in order:**
1. Can it be enforced? → test, lint rule, CI check, hook
2. Is there a skill for this kind of task? → edit that skill
3. Is it about one part of the code? → code comment, that folder's README, or a rule scoped to those files
4. Is it a repeated multi-step instruction? → skill candidate, noted in `now.md`
5. Is it a rule for the whole project? → instructions file (rare)
6. Otherwise → drop it, or park it in the inbox

The agent proposes the destination and the text; it never writes silently.

## With host capabilities
None needed. Hosts with rules scoped to file paths make step 3 sharper.

## Signals to add it
Always.
