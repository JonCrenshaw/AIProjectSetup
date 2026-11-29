# Now

*Updated: 2026-11-29 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** `main` (M0 committed directly as the initial commit; PRs start in M1)

**Milestone:** M0 Bootstrap ✅ done. Next: M1 (see [`plan.md`](plan.md) §14)

**In flight:**
- Nothing. M0 delivered: repo, license, layout, working agreements, ADRs 0001–0015, Claude Code verification notes.

**Last session:** planned the project (docs/plan.md), chose the name AIProjectSetup, public repo, Apache-2.0; bootstrapped the repo.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** Start M1. Write the pattern file format and the core pattern files in `catalog/patterns/`, then the `start` / `checkpoint` / `wrap` skills, using the M0 verification notes in [`verification/`](verification/) for anything Claude-specific.
