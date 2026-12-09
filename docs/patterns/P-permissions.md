---
title: Permission allowlist template
parent: Patterns
nav_order: 17
---

# Permission allowlist template (`P-permissions`)

*Tier: recommended · Pattern file: [`catalog/patterns/P-permissions.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-permissions.md) · Skill: [`new-project`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/new-project/SKILL.md)*

Commands that only read, and the project's gate commands, run without asking. Commands that push, merge, publish or send are left off the allowlist on purpose, so the tool's prompt is the approval.

## What it is

For a tool with a permission model, the setup interview offers a project settings file with an allowlist. It's built from three sources:

- **A fixed read-only set:** the version-control and pull-request commands the skills use to look around (status, diff, log, viewing a PR or a CI run), beyond what the tool already allows without asking.
- **One rule per gate command**, so the wrap runs the checks without a prompt each time.
- **Anything under `permissions.allow`** in `.setup/config.yml`, written tool-neutrally (`npm run lint`).

Some things are never on the list, in any shipped template or from the config: push, merge, release, publishing a package, creating issues or comments, creating or changing repositories, sending messages, deleting remote data. Local commits stay off too, since they happen only in a wrap. There are no deny rules either. A deny blocks the action even after you approve it, and the prompt is meant to be the approval.

The settings file changes how the tool behaves for everyone who opens the folder, so it's written only with your approval. Each tool's adapter builds the file in that tool's own format from the same config keys ([ADR 0024](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0024-permissions-keys-and-settings-templates.md)).

## Why

Prompts are only a check if you read them. Too many, and you learn to approve without reading. The usual way out is a blanket "allow everything" mode, which removes the check entirely. Allowing the safe, frequent commands keeps prompts rare enough that each one gets attention.

Leaving outward-facing commands off the list turns a rule into something enforced. The instructions file already says "never push or merge without a yes", but that relies on the agent remembering it. With push and merge off the allowlist, the tool itself stops and asks, so the yes is given even if the agent forgets the rule.

### In a session

*Without it:* every `git status` and test run asks for approval. After an hour of clicking "allow", you switch on the mode that allows everything. Later the agent pushes a half-finished branch and opens a PR you didn't ask for, and nothing stopped it.

*With it:* status, diffs and the test commands run quietly. The only prompts in the session are for the commit, push, PR and merge at the wrap. They're rare enough that you read each one and approve them knowing what they do.

## When you don't need it

Tools with no permission model, and people who prefer to approve every command. Then the instructions file's rule is the only check.

## Start small

Look at the last few commands you approved without thinking. Allow the read-only ones and your test command in your tool's project settings. Leave anything that writes outside your machine (push, merge, publish, post) unallowed, and don't add deny rules.

## Related

- [`P-gates`](P-gates.md): the gate commands are allowed so the wrap can run them.
- [`P-wrap`](P-wrap.md): where the commit, push and merge happen, each with a yes.
- [`P-authority`](P-authority.md): who approves what; the allowlist enforces part of it.
- [ADR 0024](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0024-permissions-keys-and-settings-templates.md): the config keys and the settings templates.
