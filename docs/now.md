# Now

*Updated: 2026-11-29 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** `main` (M1 PRs 1–5 merged)

**Milestone:** M1 Core skills + Claude manifest ✅ done ([`milestones/m1-core-skills.md`](milestones/m1-core-skills.md)). Next: M2 Setup interview (see [`plan.md`](plan.md) §14)

**In flight:**
- Nothing. M1 delivered: 11 core patterns, skills `start` / `checkpoint` / `wrap` / `adr` / `lesson`, Claude manifest `aips` 0.1.0, end-to-end run recorded in [`verification/m1-end-to-end.md`](verification/m1-end-to-end.md).

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.
- The test install (local marketplace `aips` pointing at this folder, plugin at local scope in a throwaway project) is still in the maintainer's Claude Code config; remove it or keep it for dogfooding.

**Next concrete step:** Write the M2 milestone doc (`docs/milestones/m2-setup-interview.md`): `new-project` interview, `catalog/templates/`, full `.setup/config.yml` schema (keys named so far: `paths.*`, `staleness.recap_after_days`, `gates`, `wrap.*`, `feedback.*`), retrospective capture.
