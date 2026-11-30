# Pattern file format

One file per pattern: `catalog/patterns/<ID>.md`, e.g. `P-now.md`. Each has a "why" page at `docs/patterns/<ID>.md`.

Pattern files are **tool-neutral**. They describe what the project does and refer to the capabilities in [`hosts/CONTRACT.md`](../../hosts/CONTRACT.md) ("the session-start event", "a fresh-context subagent"), never to one tool's tools, commands or file names. Each host adapter says how it provides those capabilities.

## Frontmatter

```yaml
---
id: P-now                 # stable; never reused or renamed. Feedback, config and changelog refer to it.
title: Current-state snapshot
tier: core                # core | recommended | optional
summary: One sentence, used in listings and the setup interview.
skills: [checkpoint, wrap] # shipped skills that implement or apply it (may be empty)
capabilities: []          # CONTRACT.md capabilities it uses when the host has them
requires: []              # other pattern IDs it depends on
config: []                # .setup/config.yml keys it reads (must be in catalog/config.md), with defaults in the body
guide: docs/patterns/P-now.md
---
```

## Body sections (in this order)

| Section | Content |
|---|---|
| `## What` | What the project has or does, in two or three sentences. |
| `## Why` | The problem it solves. Cite the ADR if there is one. |
| `## When you don't need it` | Honest cases where it's overhead. Core patterns say what a minimal version looks like. |
| `## Implementation` | Tool-neutral: files, instruction-file snippet, defaults, and a link to the pattern's template in `catalog/templates/` if it has one. Snippets go in fenced blocks so `new-project` can copy them. |
| `## With host capabilities` | What gets automated when the host provides a capability, by capability name. Fallback when it doesn't. |
| `## Signals to add it` | What in a project means it's time. Core patterns: "always". |

Keep each file under ~80 lines. Detailed procedure belongs in the skill; the pattern says *what* and *why*.

## Rules

- **IDs are stable.** To retire a pattern, set `tier: retired` and say what replaced it; don't delete the file.
- **Tier changes need an ADR** (see `AGENTS.md`).
- A new pattern must have come up twice (ADR 0007) and gets a guide page in the same PR.
