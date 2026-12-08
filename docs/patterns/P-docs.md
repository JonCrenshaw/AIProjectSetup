---
title: Documentation standard (doc map)
parent: Patterns
nav_order: 12
---

# Documentation standard (doc map) (`P-docs`)

*Tier: core · Pattern file: [`catalog/patterns/P-docs.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-docs.md) · Decision: [ADR 0022](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0022-doc-map-core-pattern.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

A doc map says, for each kind of explanation the project needs, where it lives and when to check it; the wrap checks every change against it.

## Why
Without a plan, explanations end up wherever the session happened to put them, and "are the docs still right?" has no list to check against. Docs stay current when they change with the change and when someone is responsible for them. Review dates help less (ADR 0022). The map gives the wrap a concrete list and gives each kind of explanation exactly one home, so docs don't contradict each other.

## When you don't need it
Never skip it. Minimal version: the five starter rows (instructions file, `now.md`, decision records, README, requirements).
