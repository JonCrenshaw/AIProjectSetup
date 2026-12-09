---
title: Home
nav_order: 1
---

# AIProjectSetup

A plugin and guide for setting up and running projects with an AI coding agent: how to start a project, keep its context across sessions, record decisions and lessons, finish each session cleanly, and keep improving the setup over time.

- **The plugin** holds the process: a setup interview for new projects, skills to start, checkpoint and wrap a session, decision records, lesson routing and a feedback loop.
- **This guide** explains why each part exists, in plain language, and when you don't need it.

## Built mainly for GitHub

The plugin works in any git project, but some steps use GitHub: opening and merging a pull request at the end of a session, and sending process feedback as a GitHub issue. On another host, or with no remote at all, those steps give you a compare link or text to paste, or stop after the commit.

It's built for Claude Code first. The skills are written so other tools can be added later.

## Where to start

- **New here?** The tutorial (coming soon) walks through install, the setup interview and a first session. Until then, the [README](https://github.com/JonCrenshaw/AIProjectSetup#readme) has the requirements and install steps.
- **Want the why?** [Patterns](patterns/README.md) has one page per pattern: what it is, why it exists, and when you don't need it.
- **Designing a big feature?** [Working with EGM](egm.md) explains how this plugin fits with the Elephant-Goldfish Model for design work.

This guide is being written now (milestone M5), so some pages are still short.
