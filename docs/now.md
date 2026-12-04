# Now

*Updated: 2026-12-04 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M4 PR 3 merged (`feat/m4-issue-form`), its test issue not yet filed

**Milestone:** M4 Feedback loop, planned 2026-12-03 ([`milestones/m4-feedback-loop.md`](milestones/m4-feedback-loop.md)); PR 2 done (send design, ADR 0029); PR 3 merged: the `process-feedback` label and issue form exist. M3 Claude hooks done 2026-12-03, released as `0.4.0`, patched in `0.4.1` and `0.4.2`. M3.5 and M2 done.

**In flight:**
- Feedback log: 7 unsent entries (counted by ADR 0029's rule), past the send threshold; `send-feedback` comes in M4 PR 4.
- Not checked: whether the form applies its label for someone without triage access. The maintainer's own test issue can't show it; PR 7's end-to-end run or the first outside issue will.
- Not checked: whether the CLI's `SessionStart` input has `model` (ADR 0028; the desktop app's doesn't).
- Seen and not fixed: the desktop app runs no status line, and fires no `SessionEnd` when a session is closed or archived ([`hosts/claude/notes.md`](../hosts/claude/notes.md)). Recovery and the nudge don't depend on either.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** File a test issue on this repo through the process feedback form (GitHub serves forms only from the default branch, so it waits for PR 3's merge): check every field renders as `### <label>` and the `process-feedback` label applies, fix the form in a small PR if not, record the result in the M4 log, then start M4 PR 4 (`feat/m4-send-feedback`).
