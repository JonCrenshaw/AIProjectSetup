# Now

*Updated: 2026-11-30 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** `main` (M2 PR 6 merged; plugin `0.2.0`)

**Milestone:** M2 Setup interview, done ([`milestones/m2-setup-interview.md`](milestones/m2-setup-interview.md)). M3 Claude hooks next (plan §14); no milestone doc yet.

**In flight:**
- M2 closed by the end-to-end run on a real new project ([`verification/m2-end-to-end.md`](verification/m2-end-to-end.md)). Fixes from it: setup commit after the retrospective, privacy and distribution sub-steps, host local-only files gitignored. Version `0.2.0`, `CHANGELOG.md` started.
- Still open from the run: `start` → `wrap` on the generated project, which happens in its first real session. Bring anything it shows back here.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.
- The local marketplace `aips` (pointing at this folder) stays in the maintainer's Claude Code config for dogfooding; the old throwaway-project install can be removed.

**Next concrete step:** write the M3 milestone doc (`docs/m3-milestone-plan`): Claude hooks (session start/end, pre-compaction, merge guard, recovery wrap, status line, settings templates), split into one-session PRs.
