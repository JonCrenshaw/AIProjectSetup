---
title: Save as you go
parent: Patterns
nav_order: 6
---

# Save as you go (`P-capture`)

*Tier: core · Pattern file: [`catalog/patterns/P-capture.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-capture.md) · Skills: [`checkpoint`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/checkpoint/SKILL.md), [`adr`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/adr/SKILL.md), [`lesson`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/lesson/SKILL.md)*

Decisions, lessons and changes of state are written down when they happen, not saved up for the end. Then a session that ends early costs some tidiness, not the context.

## What it is

A standing rule in the instructions file:

- A decision is made → write the decision record (or a short stub) now.
- A lesson is learned → route it now, to where the next mistake would happen.
- The project's state changes → one line in `now.md` now.
- An explanation is written → put it where the doc map says.

The writes are small: a stub decision record with its context and the decision is enough until the wrap tidies it. `checkpoint` bundles the state part and is safe to run at any time, with no git steps. Where the tool can run something before a conversation is summarized, it runs `checkpoint` then.

## Why

If the wrap is the only save point, everything decided in a session lives only in the conversation until the end. Two things lose it: a session that ends without a wrap (you close the window, the machine sleeps, you get pulled away) and a long conversation being summarized to make room, which keeps the gist and drops the reasons. Both are common ([ADR 0008](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0008-save-as-you-go.md)).

Writing as you go spreads the cost into small pieces that are cheap while the context is fresh. Reconstructing a lost decision later is not cheap, and usually gets the reason wrong.

### In a session

*Without it:* an hour in, you and the agent compare two caching approaches and pick the simpler one because the data changes hourly. More work follows, the conversation gets summarized, and the summary says only "chose caching approach A". The session ends without a wrap. A month later someone proposes approach B, and nobody remembers why it was turned down.

*With it:* as soon as you pick, the agent writes a four-line decision record: the two options, the choice, "data changes hourly, so B's longer cache would serve stale results". The summary and the missed wrap don't matter; the reason is in the repo.

## When you don't need it

Never skip it. It's four lines in the instructions file.

## Start small

Put the four lines in `AGENTS.md`. Then, whenever you hear yourself say "let's go with…", ask the agent to write it down before moving on.

## Related

- [`P-adr`](P-adr.md) and [`P-lessons`](P-lessons.md): where decisions and lessons go.
- [`P-now`](P-now.md): where state changes go.
- [`P-docs`](P-docs.md): where explanations go.
- [`P-wrap`](P-wrap.md): tidies what was saved; [`P-start`](P-start.md): notices when a session ended without it.
- [`P-context`](P-context.md): checkpoints before a conversation gets too long.
