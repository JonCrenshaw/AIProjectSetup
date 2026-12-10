# Now

*Updated: 2026-12-09 · last-reviewed (best practices): 2026-12-09*

**Active branch / PR:** none; M6 PR 2 (`feat/m6-custom-domain`) merged and released as **0.6.4**: `docs/CNAME` (`aips.joncrenshaw.net`), `url` and `baseurl` in `docs/_config.yml`, the README's guide links and the doc map's site row. GitHub's docs say a hand-committed `CNAME` in the publishing source sets the domain, so the repo's Pages settings needn't be touched (M6 doc, log). Before it, M6 planning (PR 1) merged.

**Milestone:** **M6 Refresh + retrofit**, active, PRs 1–2 of 13 done ([`milestones/m6-refresh-retrofit.md`](milestones/m6-refresh-retrofit.md)); M5 and earlier done. After M6: **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number).

**In flight:**
- Maintainer's machine: the `aips` marketplace comes from GitHub, not the local checkout, so skill edits don't load live until it's switched back. Its local clone was stuck at 0.6.0 after an update that fetched nothing (`hosts/claude/notes.md`): re-add the marketplace or install the CLI and update. No `claude` CLI is installed; stale local-scope installs (0.1.0 in this repo's folder) still load here until uninstalled (`hosts/claude/notes.md`). The throwaway test folder can be deleted.
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code (CLI `SessionStart` `model`, `session_id` on resume, desktop status line and `SessionEnd`, `merge-guard.sh` in auto mode) now live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review.

**Blocked / waiting on maintainer:**
- M6 PR 2, after the merge: (1) **verify `joncrenshaw.net`** in the account's Pages settings (profile Settings → Pages): the TXT record `_github-pages-challenge-JonCrenshaw` was saved 2026-12-09 but didn't resolve yet minutes later; retry Verify. Until verified, someone else could claim `aips` on GitHub (takeover risk, M6 doc log). (2) Check the repo's Pages settings show the domain, then tick "Enforce HTTPS" once offered (up to 24 h). (3) Check the landing page and a deep link load over HTTPS at the new address, and whether the old `github.io` address redirects; record both in the M6 doc's log (PR 2's done-when).
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic; the GitHub name is what matters).
- Branch protection on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer.

**Next concrete step:** M6 PR 3, `docs/m6-refresh-design` (`maintainer/sources.md` and the refresh ADR; see the M6 doc's PR table). At its start, finish the PR 2 checks above.
