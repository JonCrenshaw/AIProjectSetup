# 0015. The repo root is the Claude plugin root

- Status: Accepted; partly superseded by 0016 (names → `aips`; `agents` takes file paths, not a directory)
- Date: 2026-11-29

## Context
M0 verification showed Claude Code expects `.claude-plugin/plugin.json` at the plugin root, finds `skills/` there by default, and lets the manifest point `agents` and `hooks` at other folders inside the plugin.

## Decision
Put `.claude-plugin/plugin.json` and `marketplace.json` at the repo root. Shared `skills/` is picked up by default; the manifest points `agents` to `./hosts/claude/agents/` and `hooks` to `./hosts/claude/hooks/hooks.json`. Plugin and marketplace are both named `aiprojectsetup`.

## Consequences
- The tool-neutral layout is kept while satisfying Claude's expectations.
- The whole repo (guide, maintainer skills) is downloaded on install. Maintainer skills sit outside `skills/` so they aren't loaded.
- Plugins can't ship settings or a status line; those become templates that skills write into projects.
