---
title: Milestone planning docs
parent: Patterns
nav_order: 14
---

# Milestone planning docs (`P-milestones`)

*Tier: recommended · Pattern file: [`catalog/patterns/P-milestones.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-milestones.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

A short doc per milestone, written before the work starts, that splits the work into PRs sized to finish in one session. Planning starts with a review of the remaining roadmap and the parked ideas (ADR 0021).

## Why
Agent sessions are bounded by context. Work planned as one big push runs out of context halfway and loses its thread; work split into one-session PRs ends every session in a clean state. Writing the doc first surfaces scope questions while they're cheap, and the "out of scope" list stops the agent drifting into the next milestone.

## When you don't need it
Small projects where `now.md`'s single next step is enough, or maintenance-only work with no multi-PR goals. Start without it and add it the first time a goal needs more than two PRs.
