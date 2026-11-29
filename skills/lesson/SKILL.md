---
name: lesson
description: Route a lesson learned to where the next mistake would happen (a check, a skill, the code it concerns, or the instructions file) instead of a lessons file. Use when something cost real time or caused a bug and is likely to happen again. Proposes the destination and text; never writes without a yes.
---

# Lesson

Implements [`P-lessons`](../../catalog/patterns/P-lessons.md), as part of [`P-capture`](../../catalog/patterns/P-capture.md).

**Never write silently.** Propose; write only after the user agrees.

## 1. Check the bar

Record the lesson only if all three hold:

- (a) it cost real time or caused a bug;
- (b) it's likely to happen again;
- (c) it isn't already obvious from the code or docs.

If it fails, say which test it fails and drop it (or, if unsure, offer one line in the inbox file to triage later).

## 2. Route it

Take the **first** destination that fits:

1. **Can it be enforced?** → a test, lint rule, CI check or automated guard. Best: the mistake can't recur silently.
2. **Is there a skill for this kind of task?** (this plugin's or the project's own) → add a line to that skill at the step where the mistake happens.
3. **Is it about one part of the code or content?** → a comment at the spot, that folder's README, or a rule scoped to those files if the host supports path-scoped rules.
4. **Is it a repeated multi-step instruction?** → a skill candidate: one line in `now.md` (or the milestone doc). Write the skill once it has come up twice.
5. **Is it a rule for the whole project?** → the project instructions file. Rare: every line there is read every session.
6. **Otherwise** → drop it, or park it in the inbox.

Never create a lessons or gotchas file.

## 3. Propose

```
Lesson: <one sentence>
Bar: cost <what> · likely again because <why> · not obvious because <why>
Goes to: <destination, file and spot>
Text: <the exact line, test outline or comment>
Add it?
```

## 4. Write

On a yes, make the change. If the destination is a test or check, run it to see it pass (and, where practical, fail without the fix). Report the file in one line.
