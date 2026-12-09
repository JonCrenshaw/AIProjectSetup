---
title: Codex
parent: Tools
nav_order: 2
---

# Codex

The plugin doesn't run in OpenAI Codex yet. Its adapter is a stub ([`hosts/codex/`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/hosts/codex/README.md)) and is built in milestone M7 (planned after M6 and M8), which will fill in how Codex provides each capability in the [host contract](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/hosts/CONTRACT.md) and list what it can't.

## What's missing

Everything that needs an adapter:

- No install: the plugin isn't packaged or tested for Codex.
- No hooks: no session-start status, compaction help, session-end record, merge guard or context nudge.
- No recovery agent, and no settings template.

Nothing about how Codex behaves has been checked yet, so this page makes no claims about it. M7 checks Codex's own docs before relying on any of it, as this project does for Claude Code.

## Until then

The files the plugin writes are plain Markdown and YAML, and the project's instructions are in `AGENTS.md`, which a person or any tool can read. You can use the patterns by hand: see [Other tools](other-tools.md).

