---
title: Lessons go where the mistake would happen
parent: Patterns
nav_order: 9
---

# Lessons go where the mistake would happen (`P-lessons`)

*Tier: core · Pattern file: [`catalog/patterns/P-lessons.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-lessons.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

A lesson that clears the bar is routed to a test, skill, code comment or rule where it will be seen next time, never to a passive lessons file.

## Why
Lessons files grow long and aren't read at the moment they'd help (ADR 0010). A failing test or a line in the skill you're running can't be missed.

## When you don't need it
Never skip it. It replaces a lessons file; it doesn't add one.
