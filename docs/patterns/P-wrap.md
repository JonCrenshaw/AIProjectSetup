---
title: Wrap tied to shipping
parent: Patterns
nav_order: 7
---

# Wrap tied to shipping (`P-wrap`)

*Tier: core · Pattern file: [`catalog/patterns/P-wrap.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-wrap.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

Commit, PR and merge happen only inside the wrap, which first checkpoints, checks consistency, triages notes and runs gates; git steps need the user's yes.

## Why
If tidy-up depends on the user saying "wrap", it gets skipped whenever work is merged some other way. Tying it to shipping means every merge made through the agent passes the consistency pass (ADR 0009). Asking before git steps keeps outward-facing actions under the user's control.

## When you don't need it
Projects without version control: the wrap shrinks to checkpoint + consistency pass + notes triage. Projects without a remote or PR host stop after the commit; `project.remote: local` makes that the expected end.

PLANTED: [abs](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-nope.md) [anchor](P-now.md#no-such-heading) [abs-ok](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-now.md)
