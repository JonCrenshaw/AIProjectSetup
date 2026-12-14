---
title: Lean project instructions file
parent: Patterns
nav_order: 1
---

# Lean project instructions file (`P-instructions`)

*Tier: core · Pattern file: [`catalog/patterns/P-instructions.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-instructions.md) · Skills: [`start`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/start/SKILL.md), [`wrap`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/wrap/SKILL.md)*

One short file the agent reads at the start of every session. It holds the few things that should shape every piece of work; longer procedures live in skills.

## What it is

A file at the project root, `AGENTS.md`, in this order:

- what the project is, in a paragraph;
- the [load-bearing principle](P-principle.md);
- [who is the authority on what](P-authority.md);
- how a session starts, saves as it goes, and finishes;
- the project's conventions (commit style, branch names, what not to add).

Its budget is about 150 lines. Tools that read a file with another name get a one-line file that imports `AGENTS.md` (or points to it, where the tool can't import; then the agent reads it only if it decides to), so every tool reads the same rules.

## Why

The agent rereads this file every session, so every line costs attention every time. It's also the easiest place to put a new rule, so it grows. Earlier projects let it become a mix of rules, checklists and history, and the rules that mattered got lost among the ones that didn't.

The fix is to keep in it only what applies to every session, and to move anything that runs only sometimes (a release checklist, a review procedure) into a skill. A skill loads when it's needed; the instructions file keeps one line saying the skill exists. The wrap checks the file stays under budget, and so does a milestone's close, which proposes what to move out.

### In a session

*Without it:* the instructions file has grown to 400 lines. Near the bottom, under a heading about an old migration, is the line "never edit generated files by hand". Asked to fix a typo in an API doc, the agent edits the generated file. The fix is gone at the next build.

*With it:* the file is 90 lines and the rule is one of a handful under conventions. The agent reads it at the start, finds the source the doc is generated from, and fixes the typo there.

## When you don't need it

Never skip it. The minimal version is five lines: what the project is, the principle, and "read `docs/now.md` first".

## Start small

Write those five lines in `AGENTS.md`. Add a rule only when its absence has cost you something, and when a rule grows past a few lines, move it into its own file and leave a pointer. Reread the whole file once a month and cut what no longer applies.

## Related

- [`P-principle`](P-principle.md) and [`P-authority`](P-authority.md): the two sections it must have.
- [`P-start`](P-start.md), [`P-capture`](P-capture.md), [`P-wrap`](P-wrap.md): the session steps it names.
- [`P-milestones`](P-milestones.md): the close checks the file's size.
