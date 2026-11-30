# hosts/claude/

The full Claude Code (and Cowork) adapter: plugin manifest, hooks, agents, settings templates, status line, and Claude-specific notes. See [`docs/plan.md`](../../docs/plan.md) §8 and the M0 verification notes in [`docs/verification/`](../../docs/verification/). Capability answers: [`notes.md`](notes.md). Manifest at the repo root (`.claude-plugin/`, ADR 0015, 0016); hooks in `hooks/` (`hooks.json`, one POSIX sh script per hook, shared `lib.sh`; tests in `tests/hooks/`); host templates written into projects in `templates/` (the `CLAUDE.md` shim).
