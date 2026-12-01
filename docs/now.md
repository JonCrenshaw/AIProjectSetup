# Now

*Updated: 2026-12-01 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M3.5 PR 2 merged (`docs/m3.5-docs-research`: research and ADR 0022)

**Milestone:** M3.5 Documentation standard ([`milestones/m3.5-documentation.md`](milestones/m3.5-documentation.md)). M3 Claude hooks paused after PR 5 ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)); resumes with PR 6 after M3.5. M2 done.

**In flight:**
- M3.5 PR 2: [ADR 0022](decisions/0022-doc-map-core-pattern.md) makes `P-docs` a core pattern. The doc map is its own file (`paths.doc_map`, default `docs/doc-map.md`) with columns kind · home · check when. The wrap checks each change against it and reports misses without blocking; a whole-map pass runs at milestone close; no review dates. Sources are cited in the ADR.
- M3 PR 5 merged: `PreToolUse` merge guard. Not yet seen live: the hook loads only in a new session (M3 PR 9). Dogfooding needs `aips@aips` enabled for the folder (an untracked `.claude/settings.local.json`).

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M3.5 PR 3 (`feat/m3.5-docs-pattern`): write `P-docs`, its guide page, the doc map template, the `paths.doc_map` key, and the wrap and milestone-close steps, as ADR 0022 sets out.
