@AGENTS.md

## Claude Code notes

- The repo's working agreements are in `AGENTS.md` (imported above), so other tools read the same rules.
- Claude-specific behavior this repo relies on is checked in `docs/verification/` (doc map row). Don't state Claude Code behavior from memory; check there or in the docs.
- The start, wrap and other steps in `AGENTS.md` run through the plugin's skills (`/aips:start`, `/aips:wrap`, `/aips:adr`…). The installed copy loads, not this checkout: skill edits here load only when the `aips` marketplace points at the local folder (`hosts/claude/notes.md`).
