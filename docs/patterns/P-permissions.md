---
title: Permission allowlist template
parent: Patterns
nav_order: 17
---

# Permission allowlist template (`P-permissions`)

*Tier: recommended · Pattern file: [`catalog/patterns/P-permissions.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-permissions.md) · Skill: [`new-project`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/new-project/SKILL.md)*

Commands that only read, and the project's gate commands, run without asking. Commands that push, merge, publish or send are never on the allowlist, and your tool's own permission mode decides whether they prompt. The approval is the yes the wrap asks you for, or a standing permission you wrote into the instructions file ([`P-wrap`](P-wrap.md)).

## What it is

For a tool with a permission model, the setup interview offers a project settings file with an allowlist. It's built from three sources:

- **A fixed read-only set:** the version-control and pull-request commands the skills use to look around (status, diff, log, viewing a PR or a CI run), beyond what the tool already allows without asking.
- **One rule per gate command**, so the wrap runs the checks without a prompt each time.
- **Anything under `permissions.allow`** in `.setup/config.yml`, written tool-neutrally (`npm run lint`).

Some things are never on the list, in any shipped template or from the config: push, merge, release, publishing a package, creating issues or comments, creating or changing repositories, sending messages, deleting remote data. Local commits stay off too, since they happen only in a wrap. There are no `ask` or `deny` rules either: how much your tool asks is your choice of permission mode, and the plugin doesn't override it ([ADR 0036](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0036-permissions-follow-host-mode.md)). If you want a prompt for every push whatever the mode, add an `ask` rule to your own settings.

The settings file changes how the tool behaves for everyone who opens the folder, so it's written only with your approval. Each tool's adapter builds the file in that tool's own format from the same config keys ([ADR 0024](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0024-permissions-keys-and-settings-templates.md)). If you turn the plugin on for everyone, the interview also asks whether everyone should get each new release automatically. That includes the plugin's hooks, which run on each person's machine, so it suggests yes for a solo project and no for a shared one. With a no, each person who wants updates turns them on for themselves in that project; your tool's page says how.

When you add a check command later, or the template changes in a new release, `retrofit` compares your settings file with what it would build now and proposes each difference, one at a time. Your own rules stay as they are; the one rule it may offer to remove is an outward-facing command on the allowlist ([ADR 0046](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0046-retrofit-host-settings-and-auto-update.md)).

## Why

Prompts are only a check if you read them. Too many, and you learn to approve without reading. The usual way out is a blanket "allow everything" mode, which removes the check entirely. Allowing the safe, frequent commands keeps prompts rare enough that each one gets attention.

Leaving outward-facing commands off the list keeps your tool's own check in place. The approval is the yes the wrap asks for in chat ("never push or merge without a yes"). In a mode where the tool asks before commands it doesn't know, it also stops at push and merge, a second yes. In an automatic mode, such as Claude Code's auto mode (the default for its terminal and VS Code sessions), the tool's own review decides instead, and the wrap's yes is the one that counts.

### In a session

*Without it:* every `git status` and test run asks for approval. After an hour of clicking "allow", you switch on the mode that allows everything. Later the agent pushes a half-finished branch and opens a PR you didn't ask for, and nothing stopped it.

*With it:* status, diffs and the test commands run quietly. The only approvals in the session are the wrap's: one yes for the commit, push, PR and the merge once the checks pass. They're rare enough that you read each one and approve them knowing what they do.

## When you don't need it

Tools with no permission model, and people who prefer to approve every command. Then the instructions file's rule is the only check.

## Start small

Look at the last few commands you approved without thinking. Allow the read-only ones and your test command in your tool's project settings. Leave anything that writes outside your machine (push, merge, publish, post) unallowed.

## Related

- [`P-gates`](P-gates.md): the gate commands are allowed so the wrap can run them.
- [`P-wrap`](P-wrap.md): where the commit, push and merge happen, with your yes.
- [`P-authority`](P-authority.md): who approves what; the allowlist enforces part of it.
- [ADR 0024](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0024-permissions-keys-and-settings-templates.md): the config keys and the settings templates.
