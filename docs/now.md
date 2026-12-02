# Now

*Updated: 2026-12-02 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M3 PR 7 merged (`feat/m3-settings-templates`)

**Milestone:** M3 Claude hooks ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)). M3.5 Documentation standard done 2026-12-02 ([`milestones/m3.5-documentation.md`](milestones/m3.5-documentation.md)). M2 done.

**In flight:**
- M3 PR 7 merged: `hosts/claude/templates/settings.json` (read-only allowlist plus gate and `permissions.allow` rules added at setup; nothing outward-facing, no commits, no deny rules; plugin auto-enable; `statusLine`) and `statusline.sh` (model · context %). New keys `permissions.allow` and `permissions.auto_enable` (ADR 0024). `new-project` step 8 asks, step 10 writes. Project allow rules apply only once the folder is trusted; the status line command finds its script with `git rev-parse` because `CLAUDE_PROJECT_DIR` isn't documented for it ([`verification/m3-hooks.md`](verification/m3-hooks.md)). 58 hook tests pass.
- Not yet seen live, all left for PR 9: the merge guard (PR 5), the recovery reader as a plugin agent (PR 6), and a generated project's settings and status line (PR 7). Dogfooding needs `aips@aips` enabled for the folder (an untracked `.claude/settings.local.json`).

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M3 PR 8 (`feat/m3-context-nudge`): the status line also writes the used % to `.setup/local/`; a `UserPromptSubmit` hook suggests "checkpoint and continue fresh" once per session past the threshold (default 60%, new config key).
