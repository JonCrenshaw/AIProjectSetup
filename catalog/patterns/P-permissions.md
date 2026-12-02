---
id: P-permissions
title: Permission allowlist template
tier: recommended
summary: Read-only and gate commands run without a prompt; outward-facing commands are left off the allowlist on purpose, so the prompt is the approval.
skills: [new-project]
capabilities: [Permission model, Context usage visible]
requires: []
config: [permissions.allow, permissions.auto_enable, gates]
guide: docs/patterns/P-permissions.md
---

## What
The project ships a permission allowlist for its AI tool: commands that only read (status, diff, log, listing files) and the project's gate commands are allowed; commands that publish, push, merge, send or delete are not. The tool then asks before every outward-facing action.

## Why
Too many prompts train the user to approve without reading, and a blanket allow removes the check entirely. Allowing the safe, frequent commands keeps prompts rare enough to read; leaving outward-facing ones off means the prompt the user sees is the approval the instructions file already asks for, enforced by the tool rather than by the agent's good behavior.

## When you don't need it
Tools with no permission model, or users who prefer to approve every command. Then the instructions file's "never run git steps without a yes" rule is the only check.

## Implementation
- Allow: read-only version-control and file commands (beyond what the tool already allows without asking); one exact rule per command under `gates`; the commands under `permissions.allow`.
- Never allow, in any shipped template or from `permissions.allow`: push, merge, release, publishing a package, creating issues or posting comments, creating repositories or changing their visibility, sending messages, deleting remote data. Local commits stay off too, in templates and from `permissions.allow`: they happen only in a wrap, with a yes.
- No deny rules: a deny blocks the action even after the user approves it, and the prompt is meant to be the approval.
- Plugin auto-enable (`permissions.auto_enable`): the host settings turn the plugin on for everyone who opens the folder. Suggested for shared or public projects.
- Written into the project only with the user's approval (`new-project` step 10), since it changes how the tool behaves for everyone who opens the folder.
- Config keys: `permissions.allow`, `permissions.auto_enable`, and `gates` ([`config.md`](../config.md), ADR 0024). They're tool-neutral; each host adapter builds its own file from them.
- Template: host-specific, so it lives in the host adapter (`hosts/<tool>/templates/`), not in `catalog/templates/`. Each adapter's notes ("Permission model") say how to build it.

## With host capabilities
- **Permission model:** the host adapter supplies the allowlist file in the tool's own format and says where it goes and how to build it.
- **Context usage visible:** where the host shows context usage through a project settings file (a status line), the adapter's settings template carries it too, offered in the same interview step.
- Fallback: none. Without a permission model the tool either asks for everything or nothing, and the instructions file carries the rule alone.

## Signals to add it
- The host has a permission model.
- The user approves the same read-only commands over and over.
- The user has turned on a broad allow mode to escape prompts.
