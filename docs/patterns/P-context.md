---
title: Context hygiene
parent: Patterns
nav_order: 10
---

# Context hygiene (`P-context`)

*Tier: core · Pattern file: [`catalog/patterns/P-context.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-context.md) · Skills: [`checkpoint`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/checkpoint/SKILL.md)*

Nothing important lives only in the conversation. Parallel work, noisy output and fresh-eyes review go to a helper agent, steps are sized to fit one session, and at a step boundary in a long session it's better to save and start fresh than to let the conversation be summarized.

## What it is

A few working habits, two of them written into the instructions file:

```markdown
- Parallel work, long or noisy output, or a review that needs fresh eyes → delegate it and keep only the summary.
- At a step boundary in a long session → offer to checkpoint and continue in a fresh session.
```

The others come from other patterns: state is saved as you go ([`P-capture`](P-capture.md)), and milestone docs size each step to fit one session ([`P-milestones`](P-milestones.md)).

Where the tool supports it, the plugin adds some automation:

- **A fresh-context helper agent** (a subagent) takes work that runs in parallel, produces long or noisy output (a large log, a sweep of the codebase), or needs a reviewer who hasn't seen the work. Only its summary comes back into the session. It isn't worth it just to save context: it costs tokens and time, and Claude Code's best-practices page now lists it as advice you can stop following.
- **Before a conversation is summarized**, `checkpoint` runs, so `now.md` is current. **After**, the agent rereads `now.md` and the milestone doc.
- **Context usage is shown**, and the agent speaks up twice as it climbs, measured as how far the session is toward the point where the tool summarizes it: at 60% it offers to checkpoint and continue fresh at the next step boundary; at 90% it offers that now. The levels are `context.nudge_at` and `context.urgent_at` in `.setup/config.yml` ([ADR 0025](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0025-two-level-context-nudge.md)).

## Why

Long sessions get summarized to make room, and a summary loses detail unpredictably: it keeps what happened and drops why. Quality also drops before the limit is reached, as the conversation fills with old file contents and dead ends. If everything that matters is on disk, losing the conversation costs almost nothing, and a fresh session that starts from `now.md` is often sharper than the old one was. It's also cheaper: a large context window makes running out rare, but a long context still costs more on every turn.

### In a session

*Without it:* the agent reads three 2,000-line log files into the conversation to find one error, then carries on with the fix. Two hours later the conversation is summarized. The summary keeps "fixed the timeout", drops which config values you'd ruled out and why, and the agent suggests one of them again.

*With it:* a helper agent reads the logs and returns five lines: the error, where it starts, how often. The fix goes in and the ruled-out values go into a decision record. At 60% usage, between steps, the agent offers to checkpoint and continue fresh. The new session starts from `now.md` with nothing lost.

## Context, memory and knowledge

Writing about agents often splits what an agent knows into three kinds: **context** (what's in the session right now), **memory** (what it carries between sessions, short-term and long-term) and **knowledge** (curated reference material). This plugin's files fit that split:

| Kind | Here |
|---|---|
| Context | The live session. Disposable by design. |
| Short-term memory | `now.md`, the notes inbox, the session-end record the start step reads |
| Long-term memory | Decision records, lessons routed into checks and skills, milestone docs, the feedback log |
| Knowledge | The instructions file, the doc map and the homes it names, the pattern catalog |

Two things are different from most memory systems:

- **Relevance is decided when a fact is written, not when it's read.** There's no retrieval step that scores stored facts against the current task. Instead, each fact is put where it will be read at the right moment: the next step in `now.md`, which every session reads; a lesson in the skill it applies to; an explanation in the home the doc map names.
- **A person approves every write.** The agent proposes decision records, lessons and changes to the instructions file; you say yes. Memory that nobody reviewed tends to fill up with things that were true once.

## When you don't need it

Never skip it. On short projects it costs nothing: the habits only show up when a session runs long or the reading gets heavy.

## Start small

Two habits. Before reading something big into the conversation, ask for a summary from a helper agent instead (or read it yourself and paste only what matters). And when a session has run long and you reach a natural stopping point, update `now.md` and start a new session rather than pushing on.

## Related

- [`P-capture`](P-capture.md): what makes starting fresh safe.
- [`P-now`](P-now.md): what a fresh session reads first.
- [`P-milestones`](P-milestones.md): sizes steps to fit one session.
- [`P-wrap`](P-wrap.md): offers "carry on or start fresh" at the end.
- [ADR 0025](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0025-two-level-context-nudge.md) and [ADR 0027](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0027-nudge-measures-against-compaction.md): how the usage nudge works.
