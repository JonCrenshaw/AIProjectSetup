# Now

*Updated: 2026-12-09 · last-reviewed (best practices): 2026-12-09*

**Active branch / PR:** none; M6 planning (PR 1, `docs/m6-plan`) merged: the M6 doc, plan §14 and §16 updated, ideas `feedback-outdated-type` and `guide-custom-domain` committed to M6, new idea `verified-developer`. Before it, `docs/m6-auto-update` merged and released as **0.6.3**: the tutorial, the Claude Code page and `new-project`'s report tell users to turn on plugin auto-update. Before it, the 2026-12-09 practices review merged as **0.6.2** ([record](verification/practices-review-2026-12-09.md); ADR 0036).

**Milestone:** **M6 Refresh + retrofit**, active, PR 1 of 13 done ([`milestones/m6-refresh-retrofit.md`](milestones/m6-refresh-retrofit.md)); M5 and earlier done. After M6: **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number).

**In flight:**
- Maintainer's machine: the `aips` marketplace comes from GitHub, not the local checkout, so skill edits don't load live until it's switched back. Its local clone was stuck at 0.6.0 after an update that fetched nothing (`hosts/claude/notes.md`): re-add the marketplace or install the CLI and update. No `claude` CLI is installed; stale local-scope installs (0.1.0 in this repo's folder) still load here until uninstalled (`hosts/claude/notes.md`). The throwaway test folder can be deleted.
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code (CLI `SessionStart` `model`, `session_id` on resume, desktop status line and `SessionEnd`, `merge-guard.sh` in auto mode) now live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review.

**Blocked / waiting on maintainer:**
- M6 PR 2 (custom domain): the DNS `CNAME` `aips` → `joncrenshaw.github.io` is set (2026-12-09). Set the domain in the repo's Pages settings only after PR 2 merges: from `main` `/docs` the settings page commits a `CNAME` to `main`, and the old `baseurl` would break links.
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M6 PR 2, `feat/m6-custom-domain` (guide at `aips.joncrenshaw.net`; see the M6 doc's PR table). If DNS isn't resolving yet, start PR 3 (`docs/m6-refresh-design`) instead; the two don't depend on each other.
