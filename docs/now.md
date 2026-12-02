# Now

*Updated: 2026-12-01 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M3.5 PR 5 merged (`docs/m3.5-adopt`: this repo's doc map)

**Milestone:** M3.5 Documentation standard ([`milestones/m3.5-documentation.md`](milestones/m3.5-documentation.md)). M3 Claude hooks paused after PR 5 ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)); resumes with PR 6 after M3.5. M2 done.

**In flight:**
- M3.5 PR 5 merged: [`doc-map.md`](doc-map.md) (20 rows in two groups). The README Requirements, ADR and verification rules in `AGENTS.md`/`CLAUDE.md` now point to it. Hook behavior lives only in each script's header (`hosts/claude/notes.md` trimmed to the Claude feature + file). Plan §3 gains `doc-map.md`, `tests/` and the missing `docs/` folders. Its own wrap's consistency pass used the map.
- M3.5 PRs 3–4 merged: `P-docs` per [ADR 0022](decisions/0022-doc-map-core-pattern.md), with the wrap and milestone-close checks. `new-project` step 7 (later steps now 8–11) suggests rows by shape (code, non-code, data-heavy add-on); a row may name a planned home not yet written. Tested on three answer sets with a fresh-context agent, not yet on a real `new-project` run (PR 6).
- M3 PR 5 merged: `PreToolUse` merge guard. Not yet seen live: the hook loads only in a new session (M3 PR 9). Dogfooding needs `aips@aips` enabled for the folder (an untracked `.claude/settings.local.json`).

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M3.5 PR 6 (`test/m3.5-end-to-end`): on two throwaway projects (one data-heavy code, one non-code), run `new-project`, make a change that skips a mapped home, run the wrap and see it caught; record in `docs/verification/m3.5-end-to-end.md`, then mark M3.5 done.
