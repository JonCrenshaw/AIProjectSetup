# Now

*Updated: 2026-12-02 · last-reviewed (best practices): 2026-11-29*

**Active branch / PR:** none; M3 PR 8 merged (`feat/m3-context-nudge`)

**Milestone:** M3 Claude hooks ([`milestones/m3-claude-hooks.md`](milestones/m3-claude-hooks.md)). M3.5 Documentation standard done 2026-12-02 ([`milestones/m3.5-documentation.md`](milestones/m3.5-documentation.md)). M2 done.

**In flight:**
- M3 PR 8 merged: two-flag context nudge (ADR 0025). The status line records the context used % in `.setup/local/context.json`; `context-nudge.sh` (`UserPromptSubmit`) tells Claude to offer a checkpoint and a fresh session past `context.nudge_at` (60%, at the next step boundary) and `context.urgent_at` (90%, now), each once per climb. The status line now comes with core `P-context`, not only `P-permissions`. Hooks use `printf` instead of `echo` (dash turned `\t` in Windows paths into tabs). 76 hook tests pass (Git Bash, dash, WSL Ubuntu).
- Not yet seen live, all left for PR 9: the merge guard (PR 5), the recovery reader as a plugin agent (PR 6), a generated project's settings and status line (PR 7), and the nudge firing from a real status line record (PR 8). Dogfooding needs `aips@aips` enabled for the folder (an untracked `.claude/settings.local.json`), and this repo has no `.claude/statusline.sh` of its own yet.

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M3 PR 9 (`test/m3-end-to-end`): install locally, then on a real project see a missed wrap recovered with `aips:recovery-reader`, a merge without a wrap blocked, a compaction, and the context nudge; record in `docs/verification/m3-end-to-end.md`, fix what it shows, release `0.4.0`.
