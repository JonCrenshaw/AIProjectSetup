---
title: Scratch notes inbox
parent: Patterns
nav_order: 13
---

# Scratch notes inbox (`P-inbox`)

*Tier: recommended · Pattern file: [`catalog/patterns/P-inbox.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-inbox.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

One gitignored scratch file for half-formed notes, triaged at session start and cleared at wrap.

## How you add to it
Say "note: …" (or "park this", "later: …") in the middle of a session. The agent appends the line and keeps going with the current task. You can also edit the file directly, for example from another device.

## Where items go
At triage the agent proposes one home per item: do it now, `now.md`, a milestone for committed work (the active milestone doc, or a later milestone's row in the plan or roadmap), an idea file for anything not committed to, the plan or design doc, an ADR, a lesson, leave it, or drop it. Nothing moves without your OK.

## Why
Without a cheap place to park a thought, it either interrupts the current task or gets lost. A committed file would collect noise in history; a gitignored one stays private and costs nothing. Triage at both ends of a session keeps it from turning into a second, unread backlog.

## When you don't need it
Projects where every thought already lands in an issue tracker the agent reads, or very short-lived projects. Without it, `start` and `wrap` skip the triage step and loose ends are mentioned in chat instead.
