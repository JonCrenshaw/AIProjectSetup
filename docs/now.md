# Now

*Updated: 2026-12-04 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M4 PR 6 merged (`feat/m4-triage-feedback`)

**Milestone:** M4 Feedback loop, planned 2026-12-03 ([`milestones/m4-feedback-loop.md`](milestones/m4-feedback-loop.md)); PR 2 done (send design, ADR 0029); PR 3 done: the `process-feedback` label and issue form work, including a prefilled link. PR 4 done: `send-feedback`, with counting, offer and snooze in `P-feedback` (tested by hand; the tool path waits for PR 7). PR 5 done: the session-start hook's feedback line (122 hook tests pass in Git Bash and WSL, `sh` and `dash`; seen in a live desktop session). PR 6 done: `maintainer/triage-feedback` and `maintainer/release`, the version check as a wrap gate (ADR 0030); dry run on a synthetic issue file drafted a sensible change and set aside a planted injection. M3 Claude hooks done 2026-12-03, released as `0.4.0`, patched in `0.4.1` and `0.4.2`. M3.5 and M2 done.

**In flight:**
- Feedback log: 7 unsent entries (counted by ADR 0029's rule), past the send threshold. PR 7 sends them as the first real issue, so leave them unsent until then. Snoozed on this machine 2026-12-04 at 7 (`.setup/local/feedback.json`), which also silences the hook's line here.
- Not checked: whether the form applies its label for someone without triage access. The maintainer's own test issue can't show it; PR 7's end-to-end run or the first outside issue will.
- Not checked: whether the CLI's `SessionStart` input has `model` (ADR 0028; the desktop app's doesn't).
- Seen and not fixed: the desktop app runs no status line, and fires no `SessionEnd` when a session is closed or archived ([`hosts/claude/notes.md`](../hosts/claude/notes.md)). Recovery and the nudge don't depend on either.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M4 PR 7 (`test/m4-end-to-end`): send this repo's feedback as the first real issue with `send-feedback`, triage it with `maintainer/triage-feedback` (the tool-made issue needs the maintainer to add the label first, ADR 0030), merge the PR it drafts, release `0.5.0` with `maintainer/release`, close M4.
