---
title: Home
nav_order: 1
---

# AIProjectSetup

A plugin and guide for setting up and running projects with an AI coding agent: how to start a project, keep its context across sessions, record decisions and lessons, finish each session cleanly, and keep improving the setup over time.

- **The plugin** holds the process: a setup interview for new projects, `retrofit` for existing ones, skills to start, checkpoint and wrap a session, decision records, lesson routing and a feedback loop.
- **This guide** explains why each part exists, in plain language, and when you don't need it.

## Why use it

An AI coding agent starts every session knowing nothing about your project except what's in the files. That causes the same few problems on almost every project:

- **Each session starts from zero.** The agent re-reads everything, or guesses, and asks what you were doing. The plugin keeps a short [current-state file](patterns/P-now.md); every session [starts](patterns/P-start.md) by reading it and [ends](patterns/P-wrap.md) by updating it.
- **Decisions get made, then forgotten.** A choice settled three weeks ago gets argued again, or quietly undone. Each one is recorded as a short [decision record](patterns/P-adr.md) when it's made.
- **The same mistake happens twice.** A "lessons learned" file nobody reads doesn't stop it. A [lesson goes where the next mistake would happen](patterns/P-lessons.md): a check, a skill, or a comment next to the code.
- **Instruction files grow until they're ignored.** Rules pile up in one file the agent skims. The plugin keeps that [file short](patterns/P-instructions.md) and moves checklists into skills that load when they're needed.
- **Docs drift from the code.** Every kind of explanation gets [one home](patterns/P-docs.md), and each session's wrap checks those homes still match what changed.
- **Work ends half-done.** Uncommitted changes, an unpushed branch, a next step only the last chat knew. The [wrap](patterns/P-wrap.md) finishes each piece: state saved, [checks run](patterns/P-gates.md), merged.
- **Copied setups drift apart.** Copy a template from your last project and each copy ages on its own. Here the process lives in the plugin and updates in one place; only your project's facts live in your project.

The plugin is kept current too: a regular review checks it against the tools' docs and current practice, and feedback from projects that use it comes back as issues.

**When you don't need it:** a one-off script, an experiment you'll throw away, or anything you'll finish in one sitting. The plugin earns its keep when a project spans many sessions, when someone else (or you, months later) will pick it up, or when wrong answers would cost you.

## Built mainly for GitHub

The plugin works in any git project, but some steps use GitHub: opening and merging a pull request at the end of a session, and sending process feedback as a GitHub issue. On another host, or with no remote at all, those steps give you a compare link or text to paste, or stop after the commit.

It's built for Claude Code first. The skills are written so other tools can be added later; [Tools](hosts/README.md) says what works in each, and how to use the patterns by hand meanwhile.

## Where to start

- **New here?** The [tutorial](tutorial.md) walks through install, the setup interview and a first session.
- **Want the why?** [Patterns](patterns/README.md) has one page per pattern: what it is, why it exists, and when you don't need it.
- **Designing a big feature?** [Working with EGM](egm.md) explains how this plugin fits with the Elephant-Goldfish Model for design work.
