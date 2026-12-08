---
title: Decision records
parent: Patterns
nav_order: 8
---

# Decision records (`P-adr`)

*Tier: core · Pattern file: [`catalog/patterns/P-adr.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-adr.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

Each non-trivial decision gets a short numbered record; records are append-only and superseded, never rewritten.

## Why
Months later, "why is it like this?" has no answer in the code, and agents will undo a deliberate choice they don't know about. Rewriting old records hides how the thinking changed; superseding keeps the trail.

## When you don't need it
Projects with almost no design choices (a single document, a short script). Minimal version: a decisions line in `now.md`.
