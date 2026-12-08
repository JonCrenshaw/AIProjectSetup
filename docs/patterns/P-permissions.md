---
title: Permission allowlist template
parent: Patterns
nav_order: 17
---

# Permission allowlist template (`P-permissions`)

*Tier: recommended · Pattern file: [`catalog/patterns/P-permissions.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-permissions.md)*

> **Stub.** The full guide page (examples, how it plays out in a real session) comes in M5.

Read-only and gate commands run without a prompt; outward-facing commands are left off the allowlist on purpose, so the prompt is the approval.

## Why
Too many prompts train the user to approve without reading, and a blanket allow removes the check entirely. Allowing the safe, frequent commands keeps prompts rare enough to read; leaving outward-facing ones off means the prompt the user sees is the approval the instructions file already asks for, enforced by the tool rather than by the agent's good behavior.

## When you don't need it
Tools with no permission model, or users who prefer to approve every command. Then the instructions file's "never run git steps without a yes" rule is the only check.
