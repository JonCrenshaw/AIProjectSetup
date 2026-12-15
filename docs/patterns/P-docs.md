---
title: Documentation standard (doc map)
parent: Patterns
nav_order: 12
---

# Documentation standard (doc map) (`P-docs`)

*Tier: core · Pattern file: [`catalog/patterns/P-docs.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-docs.md) · Skills: [`wrap`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/wrap/SKILL.md), [`new-project`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/new-project/SKILL.md), [`milestone`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/milestone/SKILL.md), [`retrofit`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/retrofit/SKILL.md)*

A short table, the doc map, says where each kind of explanation in the project lives and which changes mean it needs checking. Every wrap checks the change against it.

## What it is

A file, `docs/doc-map.md` by default (`paths.doc_map`), with one row per kind of explanation:

| Kind | Home | Check when |
|---|---|---|
| Why something is the way it is | `docs/decisions/` | A decision is made or changed |
| How a module works | A README in each module folder | That module's behavior changes |
| What users need installed | README, **Requirements** | A requirement is added or dropped |
| What each column means | Next to its definition, in the schema file | A table or column is added or changed |

Every project starts with five rows: the instructions file, `now.md`, decision records, the README and requirements. The setup interview suggests more by the project's shape: architecture and reference docs for code, a style guide and sources for writing, a data model and metric definitions for data work. The rows belong to the project. Add one when a new kind of explanation turns up, and remove one when its home is gone.

At every wrap, the agent looks at what changed, finds the rows whose "check when" applies, and asks whether each home was updated or is still true. Misses are reported, not blocking: you fix the doc or say why it isn't needed. When a milestone closes, one pass goes over the whole map.

## Why

Without a plan, an explanation ends up wherever the session that wrote it happened to put it. Soon the same thing is explained in three places, two of them out of date, and "are the docs still right?" has no list to check against.

Docs stay current when they're checked as part of the change that makes them wrong, and when there's one place each kind of explanation lives. Review dates help less: they nag on a schedule unrelated to what changed, and a file's last-changed date proves nothing about whether it's true ([ADR 0022](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0022-doc-map-core-pattern.md)). The trigger column is what makes the map work: it turns "keep the docs up to date" into a question the wrap can ask about one specific change.

It suits agents in particular. An agent writing an explanation has no habit of where things go; the map tells it. An agent checking a change can walk the map row by row, which catches the indirect cases: a change to a config default that makes a sentence in the README wrong, though the README wasn't touched.

### In a session

*Without it:* the agent adds a `--format` option to the export command and updates the help text. The reference doc, the tutorial and the README each list the options, and none of them mentions `--format`. A user reads the tutorial and never finds it.

*With it:* the map has one row for the public interface, home `docs/reference.md`, check when "the interface changes". The tutorial and README link there rather than listing options. At the wrap, the agent sees the new option, checks the row, and finds the reference doc not yet updated. It says so, and the fix goes into the same PR.

## When you don't need it

Never skip it. The minimal version is the five starter rows, which take a minute to write and mostly point at files the project has anyway.

## Start small

Make `docs/doc-map.md` with three columns and the five starter rows. Add one line to your instructions file: "Writing an explanation → put it where the doc map says; if no row fits, add one." At the end of each piece of work, read down the "check when" column once.

## Related

- [`P-wrap`](P-wrap.md): runs the check on every change.
- [`P-instructions`](P-instructions.md): links to the map in one line and never copies it.
- [`P-capture`](P-capture.md): puts explanations where the map says as they're written.
- [`P-milestones`](P-milestones.md): the whole-map pass at milestone close.
- [`P-adr`](P-adr.md): the home of the "why" row.
