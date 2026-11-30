---
id: P-authority
title: Who is the authority on what
tier: core
summary: States which questions the user decides, which the agent researches, and that the agent checks facts instead of stating them from memory.
skills: []
capabilities: []
requires: [P-instructions]
config: []
guide: docs/patterns/P-authority.md
---

## What
A short section in the instructions file splitting authority: what the user decides (taste, priorities, domain judgment they hold), what the agent researches and proposes, and what the agent must check rather than state from memory.

## Why
Without it, agents either ask about everything or decide things that were the user's call. Earlier projects that wrote it down ("the agent researches the rules; the user's judgment is ground truth for taste") had fewer sessions heading the wrong way.

## When you don't need it
Never skip it. Minimal version: "The user approves every change; the agent says how sure it is."

## Implementation
- The setup interview asks where the user is expert, where they're new, and where wrong answers would hurt.
- Two or three bullets. Include where the agent should explain as it goes (the user's new areas) and where it can be brief.
- Lands in [`templates/AGENTS.md`](../templates/AGENTS.md).

```markdown
**Who is the authority on what.** The user decides <taste / priorities / ...>. The agent researches <...>, drafts, flags trade-offs, and says how sure it is (check sources; don't state from memory).
```

## With host capabilities
None needed.

## Signals to add it
Always.
