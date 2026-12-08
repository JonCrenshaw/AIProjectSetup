---
title: Context hygiene
parent: Patterns
nav_order: 10
---

# Context hygiene (`P-context`)

*Tier: core · Pattern file: [`catalog/patterns/P-context.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-context.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

Nothing important exists only in the conversation; heavy reading goes to subagents, steps fit one session, and a fresh session beats summarization at step boundaries.

## Why
Long sessions get summarized, and summaries lose detail unpredictably. If everything that matters is on disk, losing the conversation costs almost nothing.

## When you don't need it
Never skip it; on short projects it costs nothing.
