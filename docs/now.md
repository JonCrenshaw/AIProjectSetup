# Now

*Updated: 2026-12-02 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M3 PR 6 merged (`feat/m3-recovery-wrap`)

**Milestone:** M3 Claude hooks ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)). M3.5 Documentation standard done 2026-12-02 ([`milestones/m3.5-documentation.md`](milestones/m3.5-documentation.md)). M2 done.

**In flight:**
- M3 PR 6 merged: `aips:recovery-reader` agent (`hosts/claude/agents/recovery-reader.md`, in the manifest's `agents` field) and `start` step 3 using it. The breadcrumb can name the wrong session (an old one closed late), so the reader picks transcripts by time and the `SessionStart` status prints this session's transcript path (ADR 0023). A trial on the M3.5 PR 6 transcript got state, next step and decisions right, with one false positive that has since been fixed ([`verification/m3-recovery.md`](verification/m3-recovery.md)). PR 6's done-when (a genuine missed wrap, run from `start` with the plugin agent loaded) is left for PR 9's end-to-end run. 51 hook tests pass.
- M3 PR 5's merge guard and the new agent are not yet seen live: both load only in a new session (PR 9). Dogfooding needs `aips@aips` enabled for the folder (an untracked `.claude/settings.local.json`).

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M3 PR 7 (`feat/m3-settings-templates`): Claude settings and status line templates written by `new-project`.
