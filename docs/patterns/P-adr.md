---
title: Decision records
parent: Patterns
nav_order: 8
---

# Decision records (`P-adr`)

*Tier: core · Pattern file: [`catalog/patterns/P-adr.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-adr.md) · Skills: [`adr`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/adr/SKILL.md)*

Each decision that matters gets a short numbered record. Records are never rewritten: to change a decision, write a new record that supersedes the old one.

## What it is

A folder, `docs/decisions/` by default (`paths.decisions` in `.setup/config.yml`), with one file per decision:

```markdown
# 0007. Cache report results for one hour

- Status: Accepted
- Date: 2026-03-02

## Context
Reports take 40 seconds to build; the data behind them changes hourly.

## Decision
Cache each report for one hour, keyed by its filters.

## Consequences
A report can be up to an hour old. Longer caching was turned down: it would serve stale numbers.
```

Records are numbered in order, counting records on unmerged branches. A stub with only the context and the decision is fine while you work; the wrap fills in the consequences. When a decision changes, the new record says which one it supersedes, and the old record's status line becomes "Superseded by 0012". Its text stays as it was.

What needs a record: anything that changes behavior users rely on, a new dependency or service, a change to the load-bearing principle, and anything you'd otherwise have to explain twice.

## Why

Months later, "why is it like this?" has no answer in the code. The code shows what was chosen, not what was turned down or why. An agent that doesn't know a choice was deliberate will "fix" it, and it will sound reasonable doing so.

Rewriting old records hides how the thinking changed. Superseding keeps the trail: you can see what was believed, when, and what changed the answer. One rule follows from that: **lists in a record are rules.** If a record lists the commands something may run or the keys it reads, and a later change adds to that list, the old record is marked partly superseded in the same change. Otherwise it keeps reading as the contract after it's wrong.

### In a session

*Without it:* the agent notices that reports are cached for an hour and suggests caching them for a day to save more time. It sounds like a free win, you agree, and a week later someone presents numbers that are a day old.

*With it:* before proposing the change, the agent finds record 0007: one hour, because the data changes hourly, and a longer cache was turned down for serving stale numbers. It drops the idea, or, if things have changed (the data now updates nightly), proposes a new record that supersedes 0007.

## When you don't need it

Projects with almost no design choices: a single document, a short script. The minimal version is a "decisions" line in `now.md` that says what was chosen and why.

## Start small

Make a `docs/decisions/` folder. The next time you say "let's go with…", ask the agent to write a record with four headings: the title, context, decision and consequences. Number it 0001. When you change your mind later, write 0002 and point it at 0001 instead of editing 0001.

## Related

- [`P-capture`](P-capture.md): writes the record (or a stub) when the decision is made.
- [`P-wrap`](P-wrap.md): fills in stubs and checks that lists in older records still hold.
- [`P-principle`](P-principle.md): a change to the principle always gets a record.
- [`P-docs`](P-docs.md): the doc map's "why" row points here.
