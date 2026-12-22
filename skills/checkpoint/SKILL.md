---
name: checkpoint
description: Save the project's current state to disk without any git steps. Updates now.md and files loose decisions and lessons. Safe and cheap; use freely at step boundaries, before the conversation is summarized, when the user asks to save, and as the first step of a wrap.
---

# Checkpoint

Implements [`P-capture`](../../catalog/patterns/P-capture.md) and [`P-context`](../../catalog/patterns/P-context.md), writing [`P-now`](../../catalog/patterns/P-now.md).

**No git.** No commit, push, branch change or stash. A checkpoint only writes project docs, so it never needs the user's yes, but say in one line what changed.

## Project facts to read

`.setup/config.yml` if it exists; otherwise defaults (key reference: [`catalog/config.md`](../../catalog/config.md)):

| Key | Default |
|---|---|
| `paths.now` | `docs/now.md` |
| `paths.decisions` | `docs/decisions/` |
| `paths.inbox` | `notes.txt` |

## Steps

1. **Rewrite `now.md`.** Replace it, don't append. Keep the project's existing section headings; if there's no file, use the format in `P-now`. Make sure it has:
   - today's date;
   - the active branch / PR;
   - what's in flight, and what finished since the last update (one line each, no history; if the file has no heading for finished work, fold it into the in-flight line rather than adding a heading);
   - what's waiting on the user;
   - **exactly one** next concrete step.
   Keep any project-specific fields that are already there (e.g. a review date).

2. **File what's only in the conversation.** Look back over the session for:
   - decisions with no ADR → write an ADR stub with the `adr` skill (context + decision is enough). A decision is anything that changes behavior users rely on, adds a dependency, touches the load-bearing principle, or would need explaining twice: a rounding or edge-case rule counts;
   - lessons that clear the bar → propose them with the `lesson` skill (that skill asks before writing);
   - ideas or loose ends → one line in the inbox file, if the project has one; otherwise mention them.

3. **Milestone doc.** If `now.md` links an active milestone doc with a log section, add one dated line for any step finished since the last entry.

4. **Report** in one or two lines: what changed, and the next step.

## In an unattended run

In a loop started from a brief (`start`'s [`run-loop.md`](../start/run-loop.md)), nobody can be asked, and `now.md` and the milestone doc aren't written, unless the item is itself a change to one of them (ADR 0059):
- **Steps 1 and 3 write to the loop's report entry instead:** what's done, what's left, what the branch is stacked on, and the questions that wait. The review writes the shared files as each branch lands.
- **Step 2** still files decisions, on the work branch. A loose end goes in the entry, not the inbox.
- A decision that is the maintainer's is parked or decided under a delegation, as `run-loop.md` says.
- A lesson isn't written: list it under "Offers not taken" in the loop's report entry.
- No offer to continue in a fresh session: every loop is one.

## In a long session

If this checkpoint falls at the end of a step and the session has been long, offer to continue in a fresh session. `now.md` is the handover: a new session only needs to run `start`.
