---
title: Session start ritual
parent: Patterns
nav_order: 5
---

# Session start ritual (`P-start`)

*Tier: core · Pattern file: [`catalog/patterns/P-start.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-start.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

Each session begins by loading state, running staleness checks, triaging the inbox and confirming the goal before any edit.

## Why
Sessions that start editing straight away often redo or contradict earlier work, and a stale `now.md` after a merge is the usual cause. Confirming the goal costs one message and catches misunderstandings before they cost a session.

## When you don't need it
Very short sessions that only answer a question. The goal check is still worth it.
