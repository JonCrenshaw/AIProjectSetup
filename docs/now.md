# Now

*Updated: 2026-11-29 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** `main` (M2 PR 3 merged)

**Milestone:** M2 Setup interview, in progress ([`milestones/m2-setup-interview.md`](milestones/m2-setup-interview.md)). M1 done.

**In flight:**
- M2 PR 3 merged: recommended pattern files `P-inbox`, `P-milestones`, `P-ideas`, `P-gates`, `P-permissions` in `catalog/patterns/` with guide stubs; `config.md` readers updated. Their template references point at `catalog/templates/` files PR 4 creates. `P-permissions` reads no keys and has no template until M3 (template goes in the host adapter).

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.
- The test install (local marketplace `aips` pointing at this folder, plugin at local scope in a throwaway project) is still in the maintainer's Claude Code config; remove it or keep it for dogfooding.

**Next concrete step:** M2 PR 4 (`feat/m2-templates`): `catalog/templates/` for the instructions file, `now.md`, ADR format + decisions README, `feedback.md` header, milestone doc, idea file and inbox `.gitignore` line, with one documented placeholder syntax; turn the pattern files' "(M2 PR 4)" template references into links.
