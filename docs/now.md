# Now

*Updated: 2026-12-05 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M4 PR 7 part 2 (milestone close) merged, from the cloud session branch `ccr-d6279217-reh1u7` in place of `test/m4-end-to-end`

**Milestone:** M4 Feedback loop is **done** ([`milestones/m4-feedback-loop.md`](milestones/m4-feedback-loop.md)): done-when seen with #44 → `0.5.0`; closed with a doc map pass (ADR 0032), ideas review, feedback summary and `0.5.1`. Record: [`verification/m4-end-to-end.md`](verification/m4-end-to-end.md). M3, M3.5 and M2 done. Next: M5 Guide (plan §14), no doc yet.

**In flight:**
- Feedback log: 2 unsent (P-milestones, P-adr; 2026-12-05), below the threshold.
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Not checked: whether the CLI's `SessionStart` input has `model` (ADR 0028; the desktop app's doesn't), and whether a resumed session keeps its `session_id` (the hooks page doesn't say).
- Seen and not fixed: the desktop app runs no status line, and fires no `SessionEnd` when a session is closed or archived ([`hosts/claude/notes.md`](../hosts/claude/notes.md)). Recovery and the nudge don't depend on either.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M5 planning in a fresh session: the planning review in `P-milestones` (remaining roadmap, all ideas; decide `pattern-milestone-review` and `idea-intake-and-flagging`, both due at M5 planning), then write `docs/milestones/m5-guide.md`.
