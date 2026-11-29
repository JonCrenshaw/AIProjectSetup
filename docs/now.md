# Now

*Updated: 2026-11-29 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** `main` (M2 PR 2 merged)

**Milestone:** M2 Setup interview, in progress ([`milestones/m2-setup-interview.md`](milestones/m2-setup-interview.md)). M1 done.

**In flight:**
- M2 PR 2 merged: `.setup/config.yml` schema in `catalog/config.md`, commented example `catalog/templates/config.yml`, ADR 0017; skill key tables aligned. `permissions` keys (and their interview questions) moved to M3.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.
- The test install (local marketplace `aips` pointing at this folder, plugin at local scope in a throwaway project) is still in the maintainer's Claude Code config; remove it or keep it for dogfooding.

**Next concrete step:** M2 PR 3 (`feat/m2-recommended-patterns`): pattern files for `P-inbox`, `P-milestones`, `P-ideas`, `P-gates`, `P-permissions` plus guide stubs, naming their keys from `catalog/config.md`.
