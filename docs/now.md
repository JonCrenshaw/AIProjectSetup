# Now

*Updated: 2026-11-29 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** `feat/m1-claude-manifest` (M1 PR 4 of 5)

**Milestone:** M1 Core skills + Claude manifest, in progress. Plan: [`milestones/m1-core-skills.md`](milestones/m1-core-skills.md)

**In flight:**
- PRs 1–3 merged (milestone doc, pattern catalog, core skills). PR 4: Claude manifest, plugin ID `aips` (ADR 0016), `hosts/claude/notes.md`.

**Last session:** M0 bootstrap (plan, working agreements, ADRs 0001–0015, Claude Code verification notes).

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M1 PR 5: install `aips` locally and run start → checkpoint → wrap on a throwaway project outside this repo; record results in `docs/verification/m1-end-to-end.md`.
