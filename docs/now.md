# Now

*Updated: 2026-12-15 · last-reviewed (best practices): 2026-12-15 ([record](verification/practices-review-2026-12-15.md))*

**Active branch / PR:** none; M6 PR 9 (`docs/m6-retrofit-design`) merged: [ADR 0044](decisions/0044-retrofit-design.md) designs `retrofit` (one skill with adopt and upgrade paths chosen from `plugin_version`; read first, ask the gaps; writes only approved changes, summarizes in chat, then hands off to `wrap`; offers Claude's command-to-skill move; `start` points to it). The cloud task `aips practices refresh` runs on the 1st and 15th (setup in `hosts/claude/notes.md`). A ruleset on `main` requires a PR for every change (ADR 0043).

**Milestone:** **M6 Refresh + retrofit**, active, PRs 1–9 of 13 done ([`milestones/m6-refresh-retrofit.md`](milestones/m6-refresh-retrofit.md)); M5 and earlier done. After M6: **M8 Unattended runs** (`P-unattended`), before M7 (it keeps its number).

**In flight:**
- Maintainer's machine: `aips` 0.6.6 installed at user scope from the GitHub marketplace with auto-update on; the stuck clone and the stale local-scope install are gone (checked 2026-12-14). Skill edits in this checkout load only after a release, unless the marketplace is switched to the local folder (`hosts/claude/notes.md`).
- Not checked: whether the form applies its label for someone without triage access; only an outside account or the first outside issue can show it.
- Open questions about Claude Code live in [`hosts/claude/notes.md`](../hosts/claude/notes.md) ("Open questions"), rechecked at each practices review. The merge guard in auto mode was answered from the docs on 2026-12-14 (it blocks; not seen live). Its `onFailure: "continue"` on Windows without Git Bash is from the docs too, not seen live.
- Seen, not fixed: `platform.claude.com` pages are cited (ADR 0042, for one), but `scripts/cited-pages.sh` doesn't list that host, so the refresh checks them only by hand. The `aips-refresh` environment does reach it (first run, 2026-12-15). For the `fix:` PR below (the 2026-12-15 refresh's finding 7).
- Seen, not fixed: the platform's context-windows page lists Mythos as a 1M model, but the nudge's model list doesn't have it (its flags come early there). For the `fix:` PR below (the 2026-12-15 refresh's finding 6).

**Blocked / waiting on maintainer:**
- Decide whether to rename the local folder from `ClaudeProjectSetup` to `AIProjectSetup` (cosmetic). If so, rename the matching `~/.claude/projects/` folder too, so session history and memory follow.
- Required reviews on `main` (plan §16): deferred until there are outside contributors, since requiring review would block a solo maintainer. The no-approval, no-bypass ruleset is live (ADR 0043).

**Next concrete step:** one `fix:` PR outside the M6 table for the 2026-12-15 refresh's findings 6 and 7: add Mythos (1M) to the nudge's `compact_for` with a test case, after checking how its ID appears in a transcript, and add `platform\.claude\.com/docs` to `scripts/cited-pages.sh`. Then M6 PR 10, `feat/m6-retrofit`, built to ADR 0044 (a throwaway project from the local `docs/ideas/test-projects.md` list, if one fits).
