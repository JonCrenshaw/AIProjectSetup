# Now

*Updated: 2026-12-03 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M3 PR 9 merged (`test/m3-end-to-end`)

**Milestone:** M3 Claude hooks done 2026-12-03, released as `0.4.0` ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)). M3.5 Documentation standard done 2026-12-02. M2 done. Next: M4 Feedback loop (plan §14), no doc yet.

**In flight:**
- M3 PR 9: live run in the desktop app ([`verification/m3-end-to-end.md`](verification/m3-end-to-end.md)). Merge guard, missed-wrap recovery with `aips:recovery-reader`, session-start status, compaction and the nudge all seen working. Fixed: the merge guard now also covers the PowerShell tool; the nudge reads the transcript where no status line runs, with a new `context.window` key (ADR 0026). A new test checks hook, template and test files are LF (a CRLF script fails under dash). 85 hook tests pass.
- Seen and not fixed: the desktop app runs no status line, and fires no `SessionEnd` when a session is closed or archived ([`hosts/claude/notes.md`](../hosts/claude/notes.md)). Recovery and the nudge don't depend on either.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** plan M4 Feedback loop: write `docs/milestones/m4-feedback-loop.md` (PR list, out of scope, open questions), starting with the roadmap review that milestone planning includes (ADR 0021).
