---
title: Vision doc
parent: Patterns
nav_order: 18
---

# Vision doc (`P-vision`)

*Tier: recommended · Pattern file: [`catalog/patterns/P-vision.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-vision.md) · Skills: [`new-project`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/new-project/SKILL.md), [`retrofit`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/retrofit/SKILL.md), [`wrap`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/wrap/SKILL.md)*

One doc that says what the product is and does as a whole: how it's used, what's in scope, and what it must never do. The setup interview writes it from the questions it asks about your idea.

## What it is

A file, `docs/vision.md` by default (`paths.vision`), with short sections:

- **What it is**, and **who it's for and how we'll know it works**: the first user and an honest success test.
- **The core loop**: a session with the product from start to end, and its **modes** if it has more than one. For a book, a course or a blog, the reader's experience takes its place.
- **What's wrong with what exists**, and the **tensions** in the idea and how they're settled: what an AI part may and may not decide, where content comes from, what it costs and who pays.
- **Scope**: v1, later, out of scope. **What it must never do.**
- **Open questions**: what you answered "I don't know yet" during setup, kept as research items rather than guesses.

The instructions file links it, and the doc map says to check it whenever a feature changes what the product does. Changing the core loop, the scope or the never-list is your call; the agent proposes and updates the doc in the same change.

## Why

The instructions file says how to work on the project and `now.md` says what's next. Neither says what the product is for as a whole. An agent working one item at a time fills that gap with assumptions, and in an unattended run nobody is there to correct them.

In the plugin's first trial, the setup interview asked for the idea in one paragraph and went straight to a first milestone. More rounds of questions changed that milestone from building an importer to doing research first, and the answers needed somewhere to live. That's this doc, and the deeper interview that fills it ([ADR 0056](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0056-deeper-intake-and-vision.md)).

Before setup ends, a reader with no memory of the interview reads the vision, the instructions file, `now.md` and the first milestone. It lists what a session would still have to assume. You see the whole list, and answer each item or mark it as research. This "goldfish check" is the plugin's own step. It borrows one idea from [EGM](../egm.md), a reviewer that hasn't seen the conversation, and doesn't use or need EGM.

### In a session

*Without it:* a tutoring app has an AI coach. An agent adds a feature where the coach picks the next exercise on its own. The code is fine, but you meant the exercise to come from the stats and the coach only to explain it. Nothing written said so.

*With it:* the vision's tensions section says "the coach explains; the stats choose". The agent proposes the feature with the stats choosing, and says that letting the coach choose would change the vision, so it's your call.

## When you don't need it

Throwaway scripts and one-off documents. A project whose README already says what the product does, its scope and what it must never do can make the README its home instead. A design doc from EGM or another spec tool works too, if it covers the core loop and the never-list.

## Start small

Write five lines in `docs/vision.md`: who it's for, one session with it from start to end, what v1 includes, one thing it must never do, and one question you can't answer yet. Link it from `AGENTS.md`.

## Related

- [`P-docs`](P-docs.md): its row in the doc map says when to check it.
- [`P-principle`](P-principle.md): the one design rule; the vision is what the design is for.
- [`P-milestones`](P-milestones.md): research items from the vision can become the first milestone.
- [`P-unattended`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-unattended.md) (being built in M8): runs work from the vision with no one to ask.
- [ADR 0056](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0056-deeper-intake-and-vision.md): the deeper interview, the goldfish check and this pattern.
