---
id: P-docs
title: Documentation standard (doc map)
tier: core
summary: A doc map says, for each kind of explanation the project needs, where it lives and when to check it; the wrap checks every change against it.
skills: [wrap, new-project]
capabilities: [Fresh-context subagent]
requires: [P-wrap, P-instructions]
config: [paths.doc_map]
guide: docs/patterns/P-docs.md
---

## What
Every project, code or not, keeps a **doc map**: a short table listing each kind of explanation the project needs (why something is the way it is, how a feature works, what a table or column means…), the one place it lives, and which changes mean it needs checking. The wrap's consistency pass checks each change against the map, and a whole-map pass runs when a milestone closes.

## Why
Without a plan, explanations end up wherever the session happened to put them, and "are the docs still right?" has no list to check against. Docs stay current when they change with the change and when someone is responsible for them. Review dates help less (ADR 0022). The map gives the wrap a concrete list and gives each kind of explanation exactly one home, so docs don't contradict each other.

## When you don't need it
Never skip it. Minimal version: the four starter rows (instructions file, `now.md`, decision records, README).

## Implementation
- The map is its own file at `paths.doc_map` (default `docs/doc-map.md`). The instructions file links to it in one line and never copies it. Template: [`templates/doc-map.md`](../templates/doc-map.md).
- **Columns:** **Kind** (what needs explaining) · **Home** (a path, a folder, or a rule like "a README in each module folder") · **Check when** (the files or events whose change means "check this", in plain words or globs). Optional: **Checked by** (a command or test that enforces the row; it's information only, and commands still run as gates) and **Owner** (suggested when `project.team` isn't `solo`).
- The rows belong to the project. Add a row when a new kind of explanation turns up; remove one when its home is gone.
- **At every wrap:** for each changed file, find the rows whose "check when" applies, and ask whether that home was updated or is still true. Judge from the trigger, not a strict glob match: indirect drift is the case path filters miss. Also check the map: a home that no longer exists, or a new doc that no row covers.
- **Misses are reported, not blocking.** The user fixes the doc or says why it isn't needed. The reason goes in the PR body.
- **At milestone close:** one pass over the whole map. Is each home still true? Are any docs dead? (`P-milestones`.)
- **No review dates.** They nag, and a file's last-changed date proves nothing.
- **Writing for an agent reader:** plain Markdown with headings; one topic per file; link, don't copy; docs next to what they describe; one home per kind; write only what isn't obvious from the code or content; delete dead docs rather than keep them.

```markdown
- Writing an explanation → put it where the doc map ([`docs/doc-map.md`](docs/doc-map.md)) says; if no row fits, add one.
```

This line goes under "save as you go" in the instructions file; the instructions template already has it.

## With host capabilities
- **Fresh-context subagent:** give it the diff and the map, and ask which rows the change touched without updating them.
- Fallback: the agent walks the map itself during the wrap.

## Signals to add it
Always.
