---
title: Working with EGM
nav_order: 4
---

# Working with EGM

The [Elephant-Goldfish Model](https://github.com/google/elephant-goldfish-model) (EGM) is an open-source plugin, Apache-2.0, for designing and reviewing software with agents. It's published in Google's GitHub organization, though its README says it isn't an officially supported Google product. It covers the step before code: turning an idea into an approved specification. This plugin covers running the project around it. The two fit together without either copying the other ([ADR 0012](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0012-recommend-egm.md)).

## What EGM does

In EGM's terms, the *elephant* holds your project context and drafts the specification. The *goldfish* are reviewers that read the draft and its source material without the earlier conversation, so they catch what the author can no longer see. You make the trade-offs and approve the spec. It runs as skills (brainstorm, draft, review, resolve, and others) and saves approved specifications under `docs/designs/`. It works with several agent tools, Claude Code among them. Install steps and the current skill list are in [its README](https://github.com/google/elephant-goldfish-model#readme).

## How the two fit

| | EGM | This plugin |
|---|---|---|
| Covers | One feature's design, from idea to approved spec | The project's sessions, state, decisions and shipping |
| Writes | Design docs in `docs/designs/` | `now.md`, decision records, milestone docs, the doc map |
| Fresh-context review | Of a design, before code | Of a change at the wrap, a new milestone doc, and a significant decision record |

- **Use EGM for a feature big enough to need a spec.** Most work doesn't: a bug fix, a small change, a refactor with an obvious shape.
- **Link, don't copy.** A milestone doc or decision record that depends on a design links to its file in `docs/designs/` and doesn't restate it. If the design changes, there's one place to change it. A doc map row can name `docs/designs/` as the home for feature designs.
- **The milestone splits the work, the design shapes it.** An approved spec says what to build. The milestone doc splits it into one-session pull requests and tracks them. A design decision with consequences beyond the feature still gets a decision record, linking to the spec.
- **The setup's goldfish check isn't EGM.** `new-project` ends with a check of that name: a separate reader goes through the new setup files and lists what a session would have to assume to start work. It borrows EGM's idea of a reviewer without the conversation, but it reviews the project's setup, not a design, and runs whether or not EGM is installed.
- **No forking or copying.** This plugin doesn't ship EGM's skills. If EGM changes, the plugin's practices refresh (milestone M6) will pick it up.

## What's not built yet

The setup interview doesn't offer EGM yet. That's the optional pattern `P-design-review` ([available later](patterns/README.md#available-later)): it would offer to install EGM for code projects with significant features, and add a `docs/designs/` row to the doc map. Until then, install EGM yourself if you want it, and add the row by hand.
