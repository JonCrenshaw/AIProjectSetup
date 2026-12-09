---
title: Scratch notes inbox
parent: Patterns
nav_order: 13
---

# Scratch notes inbox (`P-inbox`)

*Tier: recommended · Pattern file: [`catalog/patterns/P-inbox.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-inbox.md) · Skills: [`start`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/start/SKILL.md), [`checkpoint`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/checkpoint/SKILL.md), [`wrap`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/wrap/SKILL.md)*

One scratch file for half-formed notes, kept out of git. Adding to it costs a sentence; each item gets a proper home at the next session start.

## What it is

A plain-text file, `notes.txt` by default (`paths.inbox`), listed in `.gitignore`. Anything without a home yet goes in it: a stray idea, a "check this later", a lesson that may not be worth keeping.

You add to it by saying so mid-session: "note: the export is slow on big files". The agent appends the line, confirms in a few words, and goes back to what it was doing. It doesn't act on the note or start discussing it. You can also edit the file yourself, and the agent adds its own loose ends the same way when it saves state.

At the start of the next session, the agent proposes one home for each item, choosing from those the project has:

| Home | For |
|---|---|
| Today | A task for this session |
| `now.md` | Something in flight, blocked, or next |
| A milestone | Committed work or a design question, in the active milestone doc or a later milestone's row in the plan |
| An idea file | Worth keeping, not committed to |
| The plan or design doc | Something that changes the design |
| A decision record | A decision that was already made |
| A lesson | Routed to where the next mistake would happen |
| Leave it | Stays for a later session |
| Drop it | Not worth doing, or no longer true |

Nothing moves without your OK. The wrap clears what was handled.

## Why

A thought that turns up mid-task has two bad outcomes: you act on it and lose the thread of the current task, or you don't and it's gone by tomorrow. Agents make the first worse, since they will cheerfully chase the new thing if asked about it. A cheap place to park it removes the choice.

The file is kept out of git on purpose. A committed scratch file fills history with noise, and half-formed notes shouldn't need to be presentable. Triage at both ends of a session stops it from becoming a second backlog that nobody reads. Every item finds a real home within a session or two, stays on purpose, or is dropped.

### In a session

*Without it:* halfway through fixing a date-parsing bug, you notice the import screen has no progress bar and say so. The agent starts looking at the import screen. Twenty minutes later the date bug is half-fixed, the progress bar is half-designed, and the session is out of room for either.

*With it:* you say "note: import screen needs a progress bar". The agent adds the line and finishes the date bug. At the next start, it proposes the note as an idea file, since no milestone covers the import screen yet. You agree, and it's out of the inbox.

## When you don't need it

When every thought already lands in an issue tracker the agent reads, or for a project that lives a few days. Without the inbox, `start` and `wrap` skip triage and loose ends are mentioned in chat instead.

## Start small

Create `notes.txt` and add it to `.gitignore`. Add one line to your instructions file: "Say 'note: …' and the agent appends it to `notes.txt`; triage it at session start." At the start of each session, read it top to bottom and move or delete every line.

## Related

- [`P-start`](P-start.md): triages the inbox.
- [`P-wrap`](P-wrap.md): clears what was handled.
- [`P-ideas`](P-ideas.md): the home for items worth keeping but not committed to.
- [`P-milestones`](P-milestones.md): the home for committed work.
- [`P-lessons`](P-lessons.md): where a note that turns out to be a lesson goes.
- [`P-capture`](P-capture.md): saving as you go; the inbox is for what doesn't have a home yet.
