---
title: Local gates mirrored in CI
parent: Patterns
nav_order: 16
---

# Local gates mirrored in CI (`P-gates`)

*Tier: recommended · Pattern file: [`catalog/patterns/P-gates.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-gates.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

The checks that must pass before a merge are listed once as project facts, run locally by the wrap and again in CI.

## Why
If the agent only learns about a failure from CI, it finds out after the session has moved on. If CI only runs what the agent runs locally, nothing catches a skipped step. Listing the commands once and running them in both places means a green wrap predicts a green CI, and a red CI points at a real gap rather than a different set of checks.

## When you don't need it
Non-code projects, or code projects with no automated checks yet. `gates` defaults to none and the wrap skips the step, offering to add a check once one appears. Without CI, the local half still works on its own.
