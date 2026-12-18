---
title: Other tools
parent: Tools
nav_order: 3
---

# Using the patterns by hand

You don't need the plugin to use the patterns. Every pattern, template and skill is a plain Markdown or YAML file in the repository, written for no tool in particular. With any AI coding agent that can read files in your project, or with none, you can set a project up and run its sessions from those files.

What you lose without a plugin for your tool is the automatic part: the events, guards and reviewers an adapter provides. The [last section](#what-you-do-yourself) lists those and what to do instead.

## Where things are

| You want | Look in |
|---|---|
| Why a pattern exists, and when you don't need it | [Patterns](../patterns/README.md), one page each |
| What a pattern does, its file formats and its options | [`catalog/patterns/`](https://github.com/JonCrenshaw/AIProjectSetup/tree/main/catalog/patterns), one file per pattern |
| The files a project starts with | [`catalog/templates/`](https://github.com/JonCrenshaw/AIProjectSetup/tree/main/catalog/templates), with a table of which pattern each belongs to |
| The steps of `start`, `checkpoint`, `wrap` and the rest | [`skills/`](https://github.com/JonCrenshaw/AIProjectSetup/tree/main/skills), one `SKILL.md` per skill |
| Every setting in `.setup/config.yml` and its default | [`catalog/config.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/config.md) |

## Set up a project

1. **Pick patterns.** Start with the core ones on the [Patterns](../patterns/README.md) page; add a recommended one when its "when you need it" fits.
2. **Copy the templates** your patterns use from [`catalog/templates/`](https://github.com/JonCrenshaw/AIProjectSetup/tree/main/catalog/templates): for the core patterns that's `AGENTS.md`, `now.md`, `doc-map.md`, `decisions-README.md` (as `docs/decisions/README.md`), `feedback.md` and `config.yml` (as `.setup/config.yml`); the templates README's table says where each goes. Placeholders are names in double braces; [the templates README](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/templates/README.md) says how to fill them. Fill every one, and where you have no answer, drop the whole bullet, sentence or paragraph rather than leaving it blank.
3. **Point your tool at `AGENTS.md`.** It holds the project's working agreements. If your tool reads instructions from a file with another name, make that file point to or include `AGENTS.md`, so there's one copy. Check your tool's docs for the name.
4. **Ignore local state.** Add `.setup/local/` to `.gitignore`, plus `notes.txt` if you use the [inbox](../patterns/P-inbox.md).

Or let your agent do it: give it [`skills/new-project/SKILL.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/new-project/SKILL.md) and ask it to follow the steps. The interview already handles a tool with no adapter: the project gets `AGENTS.md` and no tool-specific files.

## Run a session

A skill is a list of steps for the agent. Without a plugin, give the agent the skill's text: paste it, or ask it to read the file from a copy of the repository and follow it. For a session:

- At the start: [`skills/start/SKILL.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/start/SKILL.md). It reads `now.md`, checks for a missed wrap and confirms the goal ([why](../patterns/P-start.md)).
- At a step boundary, or before stopping for the day without shipping: [`skills/checkpoint/SKILL.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/checkpoint/SKILL.md).
- When the work is done: [`skills/wrap/SKILL.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/wrap/SKILL.md) ([why](../patterns/P-wrap.md)).

The skills read your project's details from `.setup/config.yml` and fall back to defaults, so they work the same in a project set up by hand. Where a skill uses a capability your tool doesn't have, it says what to do without it: the wrap, for example, does its consistency pass itself when there's no fresh-context reviewer.

## What you do yourself

These are the [host contract](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/hosts/CONTRACT.md)'s capabilities that an adapter would provide, and the fallback the [design](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/plan.md) sets for each (§7).

| Without | Instead |
|---|---|
| Something that runs at session start | Keep the line in `AGENTS.md` that tells the agent to run `start` first, or start each session by asking for it. |
| A record when the session ends, and transcripts to read | Recovering a missed wrap works from git alone: what was committed and what's uncommitted. Saving as you go ([`P-capture`](../patterns/P-capture.md)) matters more. |
| Help before and after the conversation is summarized | Checkpoint at each step boundary, and have the agent reread `now.md` if it seems to have lost the thread. |
| A view of how full the context is | Keep steps small enough to finish in one session ([`P-context`](../patterns/P-context.md)). |
| A guard that blocks a merge without a `now.md` update | The rule in `AGENTS.md` and the wrap's steps; you're the check. |
| Waiting for a pull request's checks before merging | If the agent can't wait, the wrap leaves the pull request open and says so; merge it once the checks pass. Or make the CI job a required check and turn on auto-merge, so the host merges when it passes ([ADR 0047](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0047-retrofit-fixes-and-wrap-waits-for-checks.md)). |
| A fresh-context reviewer | The agent does the review itself, or you open a new session with a short handover prompt and ask it to review: a reader that hasn't seen the work catches more. |
| A permission allowlist | Whatever your tool offers; allow read-only and test commands, and never allow push or merge commands. |

Process feedback still works: log friction in `.setup/feedback.md` as [`P-feedback`](../patterns/P-feedback.md) describes, and send it as an issue on the repository. The [`send-feedback`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/send-feedback/SKILL.md) steps build a prefilled issue link when the agent can't post it.
