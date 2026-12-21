---
id: P-vision
title: Vision doc
tier: recommended
summary: One doc saying what the product is and does (its core loop, modes, scope and what it must never do), written at setup from the interview's rounds and checked whenever a feature changes what the product does.
skills: [new-project, retrofit, wrap]
capabilities: [Fresh-context subagent]
requires: [P-docs]
config: [paths.vision]
guide: docs/patterns/P-vision.md
---

## What
`paths.vision` (default `docs/vision.md`) says what the product is for and how it's used: the core loop, the modes, what's in v1, what comes later and what's out of scope, what the product must never do, the tensions in the idea and how they were settled, and the questions still open. `new-project` writes it from the interview's rounds (step 1). The instructions file links it, and its doc-map row is checked whenever a feature changes what the product does.

## Why
The instructions file says how to work on the project, and `now.md` says what's next. Neither says what the product does as a whole. A session working one item at a time fills that gap with assumptions, and an unattended run has no one to ask. In the plugin's first trial, the setup's extra rounds changed the first milestone and produced a vision doc the setup had no home for. ADR 0056.

## When you don't need it
Throwaway scripts and one-off documents, or a project whose README already says all of this (make the README its home instead). A design that EGM or another spec tool owns can be the home if it covers the core loop and the never-list.

## Implementation
- Template: [`templates/vision.md`](../templates/vision.md). Sections are fitted to the project kind. A non-code project describes the reader's or audience's experience in place of a core loop, and drops a section that doesn't apply ("no answer, no line").
- Written at setup from `new-project` step 1's rounds. Each "I don't know yet" goes under **Open questions** as a research item. If `P-milestones` is on, the first milestone may be the research.
- Doc-map row (`P-docs`, "Rows by pattern"): what the product is and does → `paths.vision`, checked when a feature adds, removes or changes what the product does, a mode, the scope or the never-list, or an open question is answered.
- A change to the core loop, scope or never-list is the user's call: propose it, don't make it.
- The setup's goldfish check (`new-project` step 10.5) reads it with the instructions file, `now.md` and the first milestone doc.

```markdown
- **Vision:** [`{{paths.vision}}`]({{paths.vision}}) says what the product does, its scope and what it must never do. Read it before work that changes what the product does. A change to the core loop, the scope or the never-list is the user's call: propose it, and update the vision in the same change.
```

## With host capabilities
- **Fresh-context subagent:** the goldfish check at setup (which runs whether or not this pattern is on) reads the vision without the interview's context. Fallback: the agent checks it itself, reading only the files, and says it's a weaker check.

## Signals to add it
- The idea took more than a paragraph to explain, or has modes, an AI part, or content from somewhere else.
- Sessions keep asking "what is this for?", or a change surprised the user because it changed what the product does.
- Unattended runs are planned (`P-unattended`).
