---
title: Current-state snapshot (now.md)
parent: Patterns
nav_order: 4
---

# Current-state snapshot (now.md) (`P-now`)

*Tier: core · Pattern file: [`catalog/patterns/P-now.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-now.md) · Skills: [`start`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/start/SKILL.md), [`checkpoint`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/checkpoint/SKILL.md), [`wrap`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/wrap/SKILL.md)*

One short file that says where the project is right now. It's replaced, not appended to, and it ends in exactly one next step.

## What it is

`docs/now.md`, dated at the top:

```markdown
# Now
*Updated: 2026-03-14*
**Active branch / PR:** feat/export-csv, PR open, CI green
**Milestone:** M2 Reporting (PR 3 of 5)
**In flight:** CSV export works; Excel export not started
**Blocked / waiting on the user:** pick a date format for exports
**Next concrete step:** add the date-format setting, then Excel export
```

`checkpoint` and `wrap` rewrite it; `start` reads it first. The path can be changed with `paths.now` in `.setup/config.yml`.

## Why

A new session, or one whose conversation was just summarized to save space, needs to know where things stand in seconds. Git history, changelogs and logs answer "what happened"; none of them answers "what now". Reconstructing it from them takes a while and gets it wrong often enough to matter.

Two rules keep the file useful:

- **Replace, don't append.** An appended file turns into a log within a week, and the current state is somewhere in the middle. History already has homes: git, decision records, milestone logs.
- **Exactly one next step.** Two next steps means nobody decided which matters more. Writing one forces that decision while the context to make it is still there.

### In a session

*Without it:* you come back after a week. The agent reads the last ten commits, sees an open branch, and resumes a refactor you had already abandoned in favor of a smaller fix, which you'd only said in the last session's conversation.

*With it:* the agent reads `now.md`: "refactor dropped; next step: the one-line fix in the parser, then close the issue." It proposes that as today's goal, and you're working in a minute.

## When you don't need it

Never skip it. The minimal version is a date and a next step.

## Start small

Create `docs/now.md` with today's date and one line: what you'll do next. At the end of each session, rewrite it (don't add to it). Add the other headings when you find yourself wanting them.

## Related

- [`P-start`](P-start.md): reads it first and checks it isn't stale.
- [`P-capture`](P-capture.md): updates it as state changes, not only at the end.
- [`P-wrap`](P-wrap.md): rewrites it before every merge.
- [`P-milestones`](P-milestones.md): where history about a milestone goes instead.
