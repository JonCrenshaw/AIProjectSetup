---
id: P-start
title: Session start ritual
tier: core
summary: Each session begins by loading state, running staleness checks, triaging the inbox and confirming the goal before any edit.
skills: [start]
capabilities: [Session-start event, Run a skill, Transcript access]
requires: [P-now]
config: [staleness.recap_after_days, paths.inbox]
guide: docs/patterns/P-start.md
---

## What
A short routine at the start of every session: read the instructions file, `now.md` and the active milestone doc; check staleness (did the PR in `now.md` merge? has it been more than two weeks?); check whether the last session ended without a wrap; triage the inbox; confirm today's goal.

## Why
Sessions that start editing straight away often redo or contradict earlier work, and a stale `now.md` after a merge is the usual cause. Confirming the goal costs one message and catches misunderstandings before they cost a session.

## When you don't need it
Very short sessions that only answer a question. The goal check is still worth it.

## Implementation
- Run the `start` skill, or follow the start steps in the instructions file.
- Remote first: with a remote, fetch and compare the main branch with the remote's before reading `now.md`; if the local copy is behind, say so and offer to pull. Otherwise a merge made elsewhere leaves start proposing work that's already done.
- Staleness recap: if `now.md` is older than `staleness.recap_after_days` (default 14), open with a three-line recap.
- Missed wrap: if git shows commits or uncommitted changes newer than `now.md`, offer a recovery checkpoint before new work. A resumed session's own uncommitted work from before the pause isn't a missed wrap: say so instead.
- Setup check: a folder with work in it but no `.setup/` gets an offer of `retrofit` (an empty one, `new-project`); a `plugin_version` older than the installed plugin gets a one-line `retrofit` offer, once per installed version.
- Checks left for this start: in-flight items in `now.md` that name something to confirm at the next session start are checked before the goal is proposed.
- Stale report: if time passes between the start report and the first edit, check whether the main branch or `now.md` changed meanwhile, and run start again if so.

- Unattended runs (`P-unattended`): start also sets up a run, proposes the review of a finished one before new work, and, given a brief, runs one loop without asking.

## With host capabilities
- **Session-start event:** runs the cheap checks automatically and injects a short status, so nobody has to ask.
- **Transcript access:** lets a recovery checkpoint read the previous session instead of guessing from git. A read-only reader in a fresh context lists what it left unfiled, picking transcripts by time rather than trusting the last session-end record; the user approves each item.
- Fallback: the instructions file tells the agent to run `start` first.

## Signals to add it
Always.
