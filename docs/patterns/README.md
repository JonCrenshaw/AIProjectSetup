---
title: Patterns
nav_order: 3
has_children: true
permalink: /patterns/
---

# Patterns

One page per pattern: what it is, why it exists, and when you don't need it. The machine-readable pattern files are in [`catalog/patterns/`](https://github.com/JonCrenshaw/AIProjectSetup/tree/main/catalog/patterns).

| ID | Pattern | Tier |
|---|---|---|
| [`P-instructions`](P-instructions.md) | Lean project instructions file | core |
| [`P-principle`](P-principle.md) | Load-bearing principle | core |
| [`P-authority`](P-authority.md) | Who is the authority on what | core |
| [`P-now`](P-now.md) | Current-state snapshot (now.md) | core |
| [`P-start`](P-start.md) | Session start ritual | core |
| [`P-capture`](P-capture.md) | Save as you go | core |
| [`P-wrap`](P-wrap.md) | Wrap tied to shipping | core |
| [`P-adr`](P-adr.md) | Decision records | core |
| [`P-lessons`](P-lessons.md) | Lessons go where the mistake would happen | core |
| [`P-context`](P-context.md) | Context hygiene | core |
| [`P-feedback`](P-feedback.md) | Process feedback capture | core |
| [`P-docs`](P-docs.md) | Documentation standard (doc map) | core |
| [`P-inbox`](P-inbox.md) | Scratch notes inbox | recommended |
| [`P-milestones`](P-milestones.md) | Milestone planning docs | recommended |
| [`P-ideas`](P-ideas.md) | Ideas parking lot | recommended |
| [`P-gates`](P-gates.md) | Local gates mirrored in CI | recommended |
| [`P-permissions`](P-permissions.md) | Permission allowlist template | recommended |
| [`P-vision`](P-vision.md) | Vision doc | recommended |

**Core** patterns are part of every project the plugin sets up. **Recommended** ones are offered in the setup interview when the project shows the signals for them.

## Available later

Optional patterns have an ID but aren't built yet. The setup interview names them in one line and generates nothing. Each one is built when a milestone takes it on.

| ID | Pattern | What it would do |
|---|---|---|
| `P-design-review` | Design stage with EGM | Recommend the Elephant-Goldfish Model plugin for features that need a spec, and link to its design docs. How the two fit today: [Working with EGM](../egm.md). |
| `P-domain-audit` | Domain correctness audit | A project's own audit skill for the mistakes that would hurt most in its domain, such as a data-leakage check, sourced reference values or a proofreading pass. Planned for M10. |
| `P-costs` | Cost tracking | Where API and hosting spend is recorded, and when it's reviewed. Planned for M9. |
| `P-worktrees` | Parallel-session hygiene | For projects that run several agent sessions at once: clean up leftover worktrees and branches, and keep two sessions from editing `now.md` at once. |
| `P-unattended` | Unattended runs | Hand the project to an agent for hours from one written brief. It runs start, work and wrap itself, stops at draft pull requests unless you allow merges, and parks your decisions for you, with a setup session before each run and a review after it. Being built in M8: the skills are in, the driver that starts each loop comes next. |

## Page format

Every pattern page has the same parts, in this order, so they read alike and a new pattern's page has a shape to follow:

| Part | What goes in it |
|---|---|
| Title | The pattern's title, then its ID in code and parentheses, as on this page's table; front matter `title`, `parent: Patterns` and `nav_order` (its row in the table above). |
| Header line | One italic line: tier, a link to its pattern file, and the skills that run it, if any. |
| Summary | One or two sentences: the pattern in plain words. |
| `## What it is` | What the project has or does, concretely: which file, which step, what it looks like. |
| `## Why` | The problem it solves, and the ADR if there is one. |
| `### In a session` | A short, made-up example of how it plays out: what happens without it, and with it. Tool-neutral, like the pattern itself. |
| Extra sections (optional) | A `##` section a pattern needs and the others don't (`P-context`'s comparison with agent memory), placed after `## Why`. Rare; most pages have none. |
| `## When you don't need it` | Honest cases where it's overhead. A core pattern says what its minimal version is. |
| `## Start small` | The least you can do by hand, without the plugin, to get most of the benefit. |
| `## Related` | Other pattern pages it depends on or works with, and its ADRs. |

Pages explain; they don't carry steps. The steps live in the skill and the pattern file, and when a page and a skill disagree, the skill is right and the page gets fixed. Links to anything outside the site (`catalog/`, `skills/`, ADRs) are absolute `https://github.com/JonCrenshaw/AIProjectSetup/blob/main/…` URLs.
