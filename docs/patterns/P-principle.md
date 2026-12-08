---
title: Load-bearing principle
parent: Patterns
nav_order: 2
---

# Load-bearing principle (`P-principle`)

*Tier: core · Pattern file: [`catalog/patterns/P-principle.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-principle.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

The one design rule that, if broken, makes the project hard to change later; stated in the instructions file and checked at wrap.

## Why
An agent working one task at a time optimizes locally and will break an architectural rule it was never told about. Projects that named their principle got pushback at the right moments; projects that didn't drifted. It can't be templated, only drawn out by asking (ADR 0006).

## When you don't need it
Throwaway scripts and one-off documents. Even then, a non-code project often has one ("every claim cites a source").
