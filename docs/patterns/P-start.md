---
title: Session start ritual
parent: Patterns
nav_order: 5
---

# Session start ritual (`P-start`)

*Tier: core · Pattern file: [`catalog/patterns/P-start.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-start.md) · Skill: [`start`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/start/SKILL.md)*

Every session begins the same way: load the project's state, check it isn't stale, triage the notes inbox, and confirm the goal, all before the first edit.

## What it is

A short routine, run by the `start` skill or by hand from the instructions file:

1. **Load state:** the instructions file, `now.md`, the active milestone doc. With a remote, fetch first, so a merge made elsewhere isn't missed.
2. **Staleness:** did the PR `now.md` calls in flight merge? Is `now.md` more than two weeks old? If so, open with a three-line recap.
3. **Missed wrap:** are there commits or uncommitted changes newer than `now.md`? Then the last session ended without saving, and start offers a recovery checkpoint.
4. **Setup check:** a project with work but no setup gets an offer of `retrofit`; one set up with an older plugin version hears so once per update.
5. **Inbox and feedback:** propose a home for each note in the inbox; offer to send process feedback once enough has piled up.
6. **Confirm the goal:** propose today's goal from `now.md`'s next step and wait for a yes.

If an unattended run finished since you were last here, start proposes reviewing it before any new work.

The output is a few lines: branch, how old `now.md` is, anything stale, the proposed goal.

## Why

A session that starts editing straight away often redoes or contradicts earlier work, and the usual cause is a stale picture of the project: `now.md` still says a PR is open after it merged, or describes a plan that changed on another machine. The checks are cheap and catch exactly that.

Confirming the goal costs one message. It catches the misunderstanding that would otherwise surface an hour in, after the agent has built the wrong thing well.

Where the tool can run something when a session opens, the cheap checks run automatically and their result is waiting for the agent before you type anything.

### In a session

*Without it:* you type "carry on". The agent reads `now.md`, which says "next: open the PR for the export feature", and tries to. The PR was opened and merged yesterday from your laptop; this machine's copy is behind. Twenty minutes go into untangling a duplicate branch.

*With it:* start fetches, sees the local main branch is two commits behind, and says so. After the pull, `now.md` reads "export merged; next: Excel export". The agent proposes that and waits. You say yes, and it begins.

## When you don't need it

Very short sessions that only answer a question. The goal check is still worth it.

## Start small

At the start of each session, ask the agent to read `AGENTS.md` and `docs/now.md`, say what it thinks the goal is, and wait for your yes before editing. Add the staleness and missed-wrap checks once you've been bitten by one.

## Related

- [`P-now`](P-now.md): the file it reads.
- [`P-capture`](P-capture.md) and [`P-wrap`](P-wrap.md): what makes a missed wrap cost little, and what start checks for.
- [`P-inbox`](P-inbox.md): the notes it triages.
- [`P-feedback`](P-feedback.md): the feedback it offers to send.
- [`P-milestones`](P-milestones.md): when the goal is planning or closing a milestone, start hands over to the `milestone` skill.
