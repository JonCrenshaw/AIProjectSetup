# Now

*Updated: 2026-11-29 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** `main` (M2 PR 1 merged)

**Milestone:** M2 Setup interview, in progress ([`milestones/m2-setup-interview.md`](milestones/m2-setup-interview.md)). M1 done.

**In flight:**
- M2 PR 1 merged (milestone doc): 6 PRs (doc → config schema → recommended patterns → templates → `new-project` → end-to-end test). Recommended-tier patterns only; host settings files deferred to M3.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.
- The test install (local marketplace `aips` pointing at this folder, plugin at local scope in a throwaway project) is still in the maintainer's Claude Code config; remove it or keep it for dogfooding.

**Next concrete step:** M2 PR 2 (`feat/m2-config-schema`): full `.setup/config.yml` schema reference + ADR, aligned with the M1 skills' key tables.
