---
id: P-instructions
title: Lean project instructions file
tier: core
summary: One short instructions file that holds project context, the load-bearing principle, the authority split and conventions; checklists live in skills.
skills: [start, wrap]
capabilities: [Instructions file name]
requires: [P-principle, P-authority]
config: []
guide: docs/patterns/P-instructions.md
---

## What
The file the agent reads at the start of every session. It says what the project is, the load-bearing principle, who is the authority on what, the session start and wrap steps, and the project's conventions. Target: about 150 lines.

## Why
The agent rereads this file every session, so every line costs attention every time. Earlier projects let it grow into a mix of rules, checklists and history, and the important rules got lost. Procedures that run only sometimes belong in skills, which load only when needed.

## When you don't need it
Never skip it. A minimal version is five lines: what the project is, the principle, and "read `now.md` first".

## Implementation
- Content lives in `AGENTS.md` (the cross-tool convention). A host whose instructions file has another name gets a one-line file that imports `AGENTS.md` (or, where the host has no import, points to it: a pointer is weaker, since the agent then reads the file only if it decides to).
- Sections, in order: what this project is · load-bearing principle · authority · session start · while working · finishing (wrap) · conventions.
- A rule that grows into a checklist moves to a skill; the instructions file keeps one line pointing at it.
- The wrap's consistency pass checks the file is still under budget, and so does a milestone's close (`P-milestones`), which proposes what moves out.
- Template: [`templates/AGENTS.md`](../templates/AGENTS.md). Enabled patterns' snippets go in at its `{{pattern_sections}}`.

```markdown
## What this project is
<one paragraph>
- **Load-bearing principle:** <one sentence>
- **Authority:** <who decides what>

## Session start
Run the start skill (or: read this file, `docs/now.md` and the active milestone doc; confirm the goal).
```

## With host capabilities
- **Instructions file name:** the adapter says which file the host reads and how it imports `AGENTS.md`. If the host can audit instructions files (stale rules, missing files, contradictions), the adapter names it, and the milestone close suggests running it next to the size check.

## Signals to add it
Always.
