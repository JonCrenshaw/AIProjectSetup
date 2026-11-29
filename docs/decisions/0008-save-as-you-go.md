# 0008. Save as you go; the wrap is a tidy-up

- Status: Accepted
- Date: 2026-11-29

## Context
When the end-of-session wrap is the only time context is saved, a skipped wrap loses decisions and lessons. Wraps get skipped, especially in tools that don't prompt for them.

## Decision
Record things when they happen: an ADR (or stub) when a decision is made, a lesson routed when learned, `now.md` updated when state changes. Add a cheap `checkpoint` skill (no git) that the agent can run freely and hooks can trigger.

## Consequences
- A missed wrap costs tidiness, not context.
- More small writes during a session; the instructions must keep them brief.
