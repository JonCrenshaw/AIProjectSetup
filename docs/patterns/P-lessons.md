---
title: Lessons go where the mistake would happen
parent: Patterns
nav_order: 9
---

# Lessons go where the mistake would happen (`P-lessons`)

*Tier: core · Pattern file: [`catalog/patterns/P-lessons.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-lessons.md) · Skills: [`lesson`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/lesson/SKILL.md)*

When something goes wrong in a way that will happen again, the lesson goes where the next attempt will run into it: a check, a skill, a comment next to the code. Not into a lessons file.

## What it is

There is no lessons file. When something costs real time, the agent first checks it against a bar. Is it worth recording at all? It is only if it:

1. cost real time or caused a bug,
2. is likely to happen again, and
3. isn't already obvious from the code or docs.

If it clears the bar, the agent proposes a destination, taking the first that fits:

1. **Can it be enforced?** A test, lint rule, CI check or hook.
2. **Is there a skill for this kind of task?** A line in that skill, at the step where it went wrong.
3. **Is it about one part of the code?** A comment at the spot, that folder's README, or a rule scoped to those files.
4. **Is it a repeated multi-step instruction?** A skill candidate, noted in `now.md`.
5. **Is it a rule for the whole project?** The instructions file. Rare, since every line there is read every session.
6. **None of these?** Drop it, or park it in the inbox.

The agent proposes the destination and the text, and writes only with your yes.

## Why

Lessons files grow long, and they aren't open at the moment they'd help. Nobody rereads a 200-line list before touching the date parser. A failing test, or a line in the skill you're running, is in front of you exactly when the mistake is about to happen again ([ADR 0010](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0010-lessons-where-mistakes-happen.md)).

The order matters. A check works even when nobody remembers the lesson. A line in the instructions file costs attention in every session, whether it's relevant or not, so it comes last.

### In a session

*Without it:* the agent spends half an hour on a failing import before finding that the sample files are saved with a byte-order mark the parser chokes on. "Lesson: strip the BOM" goes into `LESSONS.md` as line 84. Two months later a different session hits the same wall.

*With it:* the agent checks the bar (it cost time, new sample files will keep arriving, and nothing in the code says so) and proposes step 1: a test with a BOM-prefixed sample, plus the one-line fix. Next time, the test fails before anyone loses half an hour.

## When you don't need it

Never skip it. It replaces a lessons file; it doesn't add one.

## Start small

When something bites you, ask: "Can a test catch this? If not, where would I be looking the next time I'm about to make this mistake?" Put it there. If the honest answer is "nowhere", drop it.

## Related

- [`P-capture`](P-capture.md): routes the lesson when it's learned, not at the end.
- [`P-instructions`](P-instructions.md): the last resort, and why it stays short.
- [`P-gates`](P-gates.md): where enforced lessons end up running.
- [`P-inbox`](P-inbox.md): where an unsure lesson waits for triage.
