# 0004. Tool-neutral skills with per-tool adapters

- Status: Accepted
- Date: 2026-11-29

## Context
The plugin should work beyond Claude. Google's EGM plugin shows one repo can serve several tools with shared skills plus small per-tool manifests.

## Decision
Skills and catalog entries are written in tool-neutral language and refer to capabilities defined in `hosts/CONTRACT.md`. Everything tool-specific (manifests, hooks, agents, settings templates) lives in `hosts/<tool>/`.

## Consequences
- Adding a tool means filling in the contract, not rewriting skills.
- Skills can't use one tool's exact tool names; a CI lint should enforce this.
- Some capabilities won't exist in every tool; the contract records the fallback.
