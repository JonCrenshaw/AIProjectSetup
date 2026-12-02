# Now

*Updated: 2026-12-02 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M3.5 PR 6 merged (`test/m3.5-end-to-end`)

**Milestone:** M3 Claude hooks ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)), resuming with PR 6. M3.5 Documentation standard done 2026-12-02 ([`milestones/m3.5-documentation.md`](milestones/m3.5-documentation.md)). M2 done.

**In flight:**
- M3.5 done. PR 6 end-to-end on two throwaway projects (data-heavy code, non-code): the wrap's consistency pass caught 9 of 9 planted doc-map misses, with no false positives ([`verification/m3.5-end-to-end.md`](verification/m3.5-end-to-end.md)). Six `new-project`/`P-docs`/`P-milestones` fixes from the run; no version bump (still 0.3.0).
- M3 PR 5 merged: `PreToolUse` merge guard. Not yet seen live: the hook loads only in a new session (M3 PR 9). Dogfooding needs `aips@aips` enabled for the folder (an untracked `.claude/settings.local.json`).

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M3 PR 6 (`feat/m3-recovery-wrap`): the recovery reader agent that summarizes a missed session's transcript for `start`'s recovery checkpoint.
