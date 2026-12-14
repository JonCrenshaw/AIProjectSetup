---
id: P-context
title: Context hygiene
tier: core
summary: Nothing important exists only in the conversation; parallel work, noisy output and fresh-eyes review go to subagents, steps fit one session, and a fresh session beats summarization at step boundaries.
skills: [checkpoint]
capabilities: [Fresh-context subagent, Pre-compaction event, Post-compaction event, Context usage visible]
requires: [P-capture, P-now]
config: [context.nudge_at, context.urgent_at, context.window]
guide: docs/patterns/P-context.md
---

## What
Working habits that keep the session's context small and its state on disk: state is saved as you go, steps are sized for one session, parallel work, long or noisy output and fresh-eyes review are delegated and only summaries come back, and at a step boundary in a long session the agent offers to checkpoint and continue fresh.

## Why
Long sessions get summarized, and summaries lose detail unpredictably. If everything that matters is on disk, losing the conversation costs almost nothing. Even when the window is large and running out is rare, a focused context gives better answers and costs less, so a fresh session at a step boundary still pays.

## When you don't need it
Never skip it; on short projects it costs nothing.

## Implementation

```markdown
- Parallel work, long or noisy output, or a review that needs fresh eyes → delegate it and keep only the summary.
- At a step boundary in a long session → offer to checkpoint and continue in a fresh session.
```

Milestone docs size steps so each fits one session.

## With host capabilities
- **Fresh-context subagent:** where parallel work, noisy output and fresh-eyes review go. Not a way to save context on its own: a subagent costs tokens and time, and hosts now compact long sessions.
- **Pre-compaction event:** checkpoint before summarization. **Post-compaction event:** reload `now.md` and the milestone doc after.
- **Context usage visible:** show usage, and nudge before quality drops: at `context.nudge_at` (default 60%) offer to checkpoint and continue fresh at the next step boundary; at `context.urgent_at` (default 90%) offer it now. Each flag speaks once per climb ([`config.md`](../config.md), ADR 0025). Where the host shows usage through a project settings file (a status line), `new-project` offers it for every project, since this pattern is core.
- Fallback: the instructions above, plus step sizing.

## Signals to add it
Always.
