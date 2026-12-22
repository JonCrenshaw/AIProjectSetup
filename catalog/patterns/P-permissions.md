---
id: P-permissions
title: Permission allowlist template
tier: recommended
summary: Read-only and gate commands run without a prompt; outward-facing commands are never allowlisted, and the host's own permission mode decides whether they prompt. The wrap's yes is the approval.
skills: [new-project, retrofit]
capabilities: [Permission model]
requires: []
config: [permissions.allow, permissions.auto_enable, permissions.auto_update, gates]
guide: docs/patterns/P-permissions.md
---

## What
The project ships a permission allowlist for its AI tool: commands that only read (status, diff, log, listing files) and the project's gate commands are allowed; commands that publish, push, merge, send or delete are not. Whether those then prompt is up to the host's permission mode: a manual mode asks, an automatic mode may let its own checks decide. The plugin adds no rules to change that (ADR 0036).

## Why
Too many prompts train the user to approve without reading, and a blanket allow removes the check entirely. Allowing the safe, frequent commands keeps prompts rare enough to read; leaving outward-facing ones off keeps the host's own check (its prompt, or its automatic review) in place. The approval itself is the yes the wrap asks for in chat; where the host prompts too, that's a second yes.

## When you don't need it
Tools with no permission model, or users who prefer to approve every command. Then the instructions file's "never run git steps without a yes" rule is the only check (with a standing permission, `P-wrap`, only the gates and the PR's checks are left).

## Implementation
- Allow: read-only version-control and file commands (beyond what the tool already allows without asking); one exact rule per command under `gates`; the commands under `permissions.allow`.
- Never allow, in any shipped template or from `permissions.allow`: push, merge, release, publishing a package, creating issues or posting comments, creating repositories or changing their visibility, sending messages, deleting remote data. Local commits stay off too, in templates and from `permissions.allow`: they happen only in a wrap, with a yes.
- No `ask` or `deny` rules: the host's permission mode is the user's choice of how much to be asked, and the plugin doesn't override it (ADR 0036). A deny would also block the action after the user's yes. A user who wants a prompt for every push adds their own `ask` rule.
- Plugin auto-enable (`permissions.auto_enable`): the host settings turn the plugin on for everyone who opens the folder. Suggested for shared or public projects.
- Plugin auto-update (`permissions.auto_update`, with auto-enable only): everyone who trusts the folder gets each new release automatically, hooks included. Asked with a warning; suggested for solo projects, not shared ones. Where the host's project settings override a user's own update setting, a no leaves each person to turn it on for themselves in that project (ADR 0046).
- Keeping it current: `retrofit` compares an existing settings file with what the template and keys build now (a gate added later, a changed template) and proposes each difference; the user's own rules stay (ADR 0046).
- Written into the project only with the user's approval (`new-project` step 10, `retrofit` step 5), since it changes how the tool behaves for everyone who opens the folder.
- Config keys: `permissions.allow`, `permissions.auto_enable`, `permissions.auto_update`, and `gates` ([`config.md`](../config.md), ADR 0024). They're tool-neutral; each host adapter builds its own file from them.
- Template: host-specific, so it lives in the host adapter (`hosts/<tool>/templates/`), not in `catalog/templates/`. Each adapter's notes ("Permission model") say how to build it.

## With host capabilities
- **Permission model:** the host adapter supplies the allowlist file in the tool's own format and says where it goes and how to build it.
- Fallback: none. Without a permission model the tool either asks for everything or nothing, and the instructions file carries the rule alone, as it does in any mode where the host doesn't prompt.

## Signals to add it
- The host has a permission model.
- The user approves the same read-only commands over and over.
- The user has turned on a broad allow mode to escape prompts.
