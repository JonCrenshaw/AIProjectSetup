# 0005. Claude first; other tools second

- Status: Accepted
- Date: 2026-11-29

## Context
The maintainer works mainly in Claude Code. OpenAI's plugin system (Codex and ChatGPT) can load the same skills, but building and testing several adapters at once would slow everything down.

## Decision
Build the Claude adapter fully in v1. Other adapters start as stubs and are filled in later (Codex in M7).

## Consequences
- Faster v1, tested in real use.
- Risk of Claude assumptions leaking into shared skills; mitigated by 0004's lint and a contract review when the second tool is added.
