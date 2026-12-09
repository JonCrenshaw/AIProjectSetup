---
title: Ideas parking lot
parent: Patterns
nav_order: 15
---

# Ideas parking lot (`P-ideas`)

*Tier: recommended · Pattern file: [`catalog/patterns/P-ideas.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-ideas.md) · Skills: [`milestone`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/milestone/SKILL.md), [`start`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/start/SKILL.md)*

One short committed file per idea the project hasn't committed to. They're reviewed whenever a milestone is planned and pruned when one closes.

## What it is

A folder, `docs/ideas/` by default (`paths.ideas`), with one file per idea. Each file has a few lines: the idea, why it might matter, and what would make it worth doing.

```markdown
# Add a progress bar to the import screen

*Parked: 2026-03-02 (from the inbox). Not committed to.*

**Idea:** Show rows imported out of total while a file loads.

**Why it might matter:** Large imports look frozen; two users have reported "it hung".

**Worth doing when:** imports over 10,000 rows are common, or a third report comes in.
```

Every item of future work is in exactly one of three states, and each state has one home:

| State | Home |
|---|---|
| **Idea**: not committed | A file in the ideas folder |
| **Committed**: decided, to be done | A milestone: the active milestone doc, or a later milestone's row in the plan |
| **Open design question** | With the work it blocks |

There's no "committed but unscheduled". If you can't name a milestone for it, it's still an idea.

When a milestone is planned, each idea is reviewed: commit it to this or a later milestone, keep it, or drop it. Committing one means adding it to the milestone and deleting the file. When a milestone closes, ideas that have sat untouched for several milestones are candidates for deletion.

## Why

Good ideas come up all the time in agent sessions, often from the agent itself. Acting on them mid-task derails the session. Not writing them down loses them. The inbox holds them for a day or two, but an idea that may wait months needs a home that's committed and linkable.

One file per idea keeps each one small, lets a milestone doc or decision record link to it, and makes deleting it a clean change with its history intact. Keeping committed work out of the folder means it answers one question: "what haven't we decided yet?" Reviewing the folder at every milestone planning is what keeps it from becoming a graveyard ([ADR 0021](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0021-three-states-for-future-work.md)).

### In a session

*Without it:* a list called "someday" at the bottom of the plan grows to forty lines. Some items were done months ago, some were quietly committed to a milestone and are listed twice, and nobody reads it any more.

*With it:* while planning the next milestone, the agent lists the six idea files. Two are now worth doing and move into the new milestone's PR table, so their files are deleted. One is no longer true and is dropped. Three stay. The milestone doc's first log line says which went where.

## When you don't need it

When the team already keeps ideas in an issue tracker, or when there are few enough that the inbox and `now.md` cover them.

## Start small

Make a `docs/ideas/` folder. When an idea comes up that you won't do now, write three lines in a new file: the idea, why, and when it would be worth doing. Whenever you plan the next chunk of work, read the folder and decide on each file.

## Related

- [`P-inbox`](P-inbox.md): where most ideas start, before triage.
- [`P-milestones`](P-milestones.md): reviews the ideas at planning and prunes them at close.
- [`P-now`](P-now.md): holds the next step, never a list of ideas.
- [ADR 0021](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0021-three-states-for-future-work.md): the three states for future work.
