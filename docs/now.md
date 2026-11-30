# Now

*Updated: 2026-11-30 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** `main` (M3 PR 2 merged; plugin `0.3.0`)

**Milestone:** M3 Claude hooks, in progress ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)). M2 done ([`milestones/m2-setup-interview.md`](milestones/m2-setup-interview.md)).

**In flight:**
- M3 PR 2 done: hook questions answered in `docs/verification/m3-hooks.md`; ADR 0020 sets POSIX sh hooks, `.setup/local/` for per-machine state, quiet unless `.setup/` exists, `hooks.enabled` off switch. README now has a Requirements list; AGENTS.md says to keep it current.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.
- The local marketplace `aips` (pointing at this folder) stays in the maintainer's Claude Code config for dogfooding; the old throwaway-project install can be removed.

**Next concrete step:** M3 PR 3 (`feat/m3-session-hooks`): `lib.sh`, the `tests/hooks/` runner, `SessionStart` status and `SessionEnd` breadcrumb, and a `.setup/config.yml` for this repo so the hooks run here.
