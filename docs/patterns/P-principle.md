---
title: Load-bearing principle
parent: Patterns
nav_order: 2
---

# Load-bearing principle (`P-principle`)

*Tier: core · Pattern file: [`catalog/patterns/P-principle.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-principle.md) · Skills: [`wrap`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/wrap/SKILL.md), [`adr`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/adr/SKILL.md)*

The one design rule that, if broken, makes the project hard to change later. It's written near the top of the instructions file, and every wrap asks whether the change respects it.

## What it is

One sentence naming the rule, and one saying how to tell when a change breaks it. For example:

- "Configuration is data, not code. *If a change puts a customer's settings in an `if`, it's wrong; stop and discuss.*"
- "The engine never knows about the UI. *If engine code imports anything from the UI folder, it's wrong.*"
- For a research report: "Every claim cites a source. *If a sentence states a fact with no citation, it's not done.*"

A change that would break the principle needs a decision record (ADR) first, so breaking it is a choice someone made, not an accident.

## Why

An agent works one task at a time and does what makes that task easiest. If the easiest fix breaks a rule it was never told about, it will break the rule, and the code still works, so nobody notices until the project gets hard to change. Projects that named their principle got pushback at the right moments; projects that didn't drifted.

The principle can't come from a template, because it's different for every project. The setup interview draws it out by asking ([ADR 0006](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0006-discovery-interview.md)), and offers candidates if you aren't sure.

### In a session

*Without it:* a reporting tool serves several customers. One wants a different date format, and the quickest fix is `if customer == "acme"` in the formatter. The agent makes it, the tests pass, and three months later there are forty such branches.

*With it:* the instructions file says "configuration is data, not code". The agent proposes a date-format setting per customer instead, and says the one-line `if` would break the principle. You pick the setting, or decide the `if` is fine this once and record why.

## When you don't need it

Throwaway scripts and one-off documents. Even then, a non-code project often has one ("every claim cites a source").

## Start small

Ask yourself: "What's the one rule that, if broken, makes this hard to change later?" Write the answer and its symptom as two sentences near the top of `AGENTS.md`. If nothing comes to mind, leave a placeholder and revisit the first time the same kind of rework happens twice.

## Related

- [`P-instructions`](P-instructions.md): where it's written.
- [`P-wrap`](P-wrap.md): the consistency pass asks whether the change respects it.
- [`P-adr`](P-adr.md): the record a deliberate exception needs.
- This repo's own: "the process lives in the plugin; project facts live in the project" ([ADR 0002](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0002-process-in-plugin-facts-in-project.md)).
