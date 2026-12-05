# Now

*Updated: 2026-12-04 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M4 PR 7 part 1 merged (`feat/m4-triage-feedback-44`), closing #44

**Milestone:** M4 Feedback loop ([`milestones/m4-feedback-loop.md`](milestones/m4-feedback-loop.md)); PRs 1–6 done. PR 7 part 1 done: this repo's feedback was sent as #44 with `send-feedback` (the `gh` path), triaged with `maintainer/triage-feedback` into six small catalog changes (ADR 0031 for the doc map's requirements row), and released as `0.5.0` citing #44. That meets the milestone's done-when; record in [`verification/m4-end-to-end.md`](verification/m4-end-to-end.md). M3, M3.5 and M2 done.

**In flight:**
- Feedback log: 0 unsent (all 7 sent in #44).
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Not checked: whether the CLI's `SessionStart` input has `model` (ADR 0028; the desktop app's doesn't), and whether a resumed session keeps its `session_id` (the hooks page doesn't say).
- Seen and not fixed: the desktop app runs no status line, and fires no `SessionEnd` when a session is closed or archived ([`hosts/claude/notes.md`](../hosts/claude/notes.md)). Recovery and the nudge don't depend on either.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M4 PR 7 part 2 (`test/m4-end-to-end`), in a fresh session: the milestone close (whole doc map pass, including PR 5's notes on ADR 0020 and plan §11; ideas pruned; the milestone's feedback summary), the recovery reader's note on why its summaries are checked, `P-ideas` partial commits, a `0.5.1` release if any of that is user-visible, then mark M4 done.
