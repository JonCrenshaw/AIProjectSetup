---
title: Save as you go
parent: Patterns
nav_order: 6
---

# Save as you go (`P-capture`)

*Tier: core · Pattern file: [`catalog/patterns/P-capture.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-capture.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

Decisions, lessons and state changes are written down when they happen, so a missed wrap costs tidiness, not context.

## Why
If the wrap is the only save point, every skipped wrap and every summarized conversation loses decisions (ADR 0008). Small writes as you go are cheap; reconstructing a lost decision is not.

## When you don't need it
Never skip it. It's three lines in the instructions file.
