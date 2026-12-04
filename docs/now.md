# Now

*Updated: 2026-12-04 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M4 PR 2 merged (`docs/m4-feedback-design`)

**Milestone:** M4 Feedback loop, planned 2026-12-03 ([`milestones/m4-feedback-loop.md`](milestones/m4-feedback-loop.md)); PR 2 done: the send design is ADR 0029. M3 Claude hooks done 2026-12-03, released as `0.4.0`, patched in `0.4.1` and `0.4.2`. M3.5 and M2 done.

**In flight:**
- Feedback log: 5 unsent entries, at the send threshold; `send-feedback` comes in M4 PR 4. (The earlier "5" was 4 entries plus the header's format example, M4 design question 2; today's wrap added the fifth.)
- Not checked: whether the CLI's `SessionStart` input has `model` (ADR 0028; the desktop app's doesn't).
- Seen and not fixed: the desktop app runs no status line, and fires no `SessionEnd` when a session is closed or archived ([`hosts/claude/notes.md`](../hosts/claude/notes.md)). Recovery and the nudge don't depend on either.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M4 PR 3 (`feat/m4-issue-form`): create the `process-feedback` label, then write `.github/ISSUE_TEMPLATE/process-feedback.yml` with ADR 0029's batch fields, and file a test issue through the form to confirm every field and the label (including whether the label applies for someone without triage access).
