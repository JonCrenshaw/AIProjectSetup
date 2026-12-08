---
title: Who is the authority on what
parent: Patterns
nav_order: 3
---

# Who is the authority on what (`P-authority`)

*Tier: core · Pattern file: [`catalog/patterns/P-authority.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-authority.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

States which questions the user decides, which the agent researches, and that the agent checks facts instead of stating them from memory.

## Why
Without it, agents either ask about everything or decide things that were the user's call. Earlier projects that wrote it down ("the agent researches the rules; the user's judgment is ground truth for taste") had fewer sessions heading the wrong way.

## When you don't need it
Never skip it. Minimal version: "The user approves every change; the agent says how sure it is."
