---
title: Process feedback capture
parent: Patterns
nav_order: 11
---

# Process feedback capture (`P-feedback`)

*Tier: core · Pattern file: [`catalog/patterns/P-feedback.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-feedback.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

Friction with the process is logged locally and silently, tagged by pattern ID, and offered for sending (with preview and approval) when a threshold is reached.

## Why
The plugin should improve from real use, but a feedback command nobody remembers never runs (ADR 0011). Feedback is public, so it describes the process, never the project (ADR 0014).

## When you don't need it
Opt out at setup (`feedback.mode: never`: nothing is logged). Confidential or employer projects use `private`: entries are logged but never offered or sent.
