---
title: Who is the authority on what
parent: Patterns
nav_order: 3
---

# Who is the authority on what (`P-authority`)

*Tier: core · Pattern file: [`catalog/patterns/P-authority.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-authority.md)*

A few lines in the instructions file saying which questions you decide, which the agent researches and proposes, and that the agent checks facts instead of stating them from memory.

## What it is

Two or three bullets, written from what you told the setup interview about where you're expert, where you're new, and where a wrong answer would hurt:

- **You decide:** taste, priorities, and the domain judgment you hold (what the product should do, what reads well, what the customer meant).
- **The agent researches and proposes:** current practices, library choices, the rules of a domain you're new to. It drafts, flags trade-offs, and says how sure it is.
- **The agent checks, not recalls:** tool behavior, API details, versions, anything that changes. It looks at the docs or the code and says where the answer came from.

It also says where the agent should explain as it goes (your new areas) and where it can be brief (your expert ones).

## Why

Without it, an agent falls into one of two habits. It asks about everything, so you spend the session approving trivia. Or it decides things that were yours to decide, confidently, and you find out later. Both come from not knowing where the line is.

The third bullet matters as much as the first two. An agent's memory of how a tool works is often out of date or simply wrong, and it sounds the same either way. Saying "check, don't recall" in the instructions file makes "I checked the docs; this is from the page dated …" the normal answer. Earlier projects that wrote the split down ("the agent researches the rules; the user's judgment is ground truth for taste") had fewer sessions heading the wrong way.

### In a session

*Without it:* you ask for a settings page. The agent picks a component library, invents a layout, and states that the framework's router "doesn't support nested routes", from memory. You redo the layout, and an hour later find the router does support them.

*With it:* the instructions file says you decide layout and wording, and the agent checks framework behavior. The agent sketches two layouts and asks which, looks up the router's docs, and links the page that shows nested routes are supported.

## When you don't need it

Never skip it. The minimal version is one line: "The user approves every change; the agent says how sure it is."

## Start small

Write that one line in `AGENTS.md`. The first time the agent decides something you wanted to decide, or asks about something you didn't care about, add a bullet naming that kind of question.

## Related

- [`P-instructions`](P-instructions.md): where it's written.
- [`P-wrap`](P-wrap.md): outward-facing steps (push, merge) always need your yes, whatever the split says: at each wrap, or once as a standing permission written in `AGENTS.md`.
