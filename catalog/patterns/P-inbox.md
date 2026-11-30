---
id: P-inbox
title: Scratch notes inbox
tier: recommended
summary: One gitignored scratch file for half-formed notes, triaged at session start and cleared at wrap.
skills: [start, checkpoint, wrap]
capabilities: []
requires: [P-start, P-wrap]
config: [paths.inbox]
guide: docs/patterns/P-inbox.md
---

## What
A single plain-text file (default `notes.txt`) where the user and the agent drop anything that has no home yet: a stray idea, a "check this later", a lesson that might not pass the bar. It is gitignored. `start` proposes a home for each item; `wrap` clears what has been handled.

## Why
Without a cheap place to park a thought, it either interrupts the current task or gets lost. A committed file would collect noise in history; a gitignored one stays private and costs nothing. Triage at both ends of a session keeps it from turning into a second, unread backlog.

## When you don't need it
Projects where every thought already lands in an issue tracker the agent reads, or very short-lived projects. Without it, `start` and `wrap` skip the triage step and loose ends are mentioned in chat instead.

## Implementation
- The file lives at `paths.inbox` (default `notes.txt`) and is listed in `.gitignore`.
- Nothing is moved out of the inbox without the user's agreement.
- Template: [`templates/inbox.gitignore`](../templates/inbox.gitignore), appended to the project's `.gitignore`.

```markdown
## Inbox
`notes.txt` (gitignored) is a scratch inbox. Drop anything without a home there. Triage it at session start; clear what's handled at wrap.
```

## With host capabilities
None needed: it's a file the agent reads and writes. The session-start event can report "inbox has N items" in its status.

## Signals to add it
- The user often says "remind me to…" or "not now, but…".
- Loose ends from one session get forgotten by the next.
- Default on for most projects; skip only when the user prefers an issue tracker.
