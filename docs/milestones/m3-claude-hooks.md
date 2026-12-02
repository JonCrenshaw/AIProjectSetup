# M3: Claude hooks

*Status: in progress (paused after PR 5 for M3.5, done 2026-12-02); PR 6 done 2026-12-02; next is PR 7 · started 2026-11-30 · plan: [`plan.md`](../plan.md) §4, §8, §9, §14*

## Goal

On Claude Code, the session loop gets help from automation: a session opens with a short status, a missed wrap is caught and recovered from the previous transcript, compaction loses nothing, a merge can't skip the wrap, and context usage is visible with a nudge before it gets tight. Projects get the Claude settings files (allowlist, plugin auto-enable, status line) from the setup interview.

**Done when:** missed-wrap recovery is demonstrated, and the merge guard blocks as designed (plan §14).

## Out of scope

- **Feedback count in the session-start status** (plan §8 `SessionStart` row): M4, with thresholds and snooze. M3's status leaves a slot for it.
- **Fresh-context reviewer agent** (plan §8): later. No M3 goal needs it; the wrap consistency pass keeps using the general-purpose subagent. (Maintainer's choice, 2026-11-30.)
- **`retrofit` writing settings into existing projects:** M6. M3 writes them only from `new-project`.
- **Other hosts:** hooks are Claude-only. The tool-neutral fallbacks (the `start` skill's own missed-wrap check, offering checkpoints by instruction) stay as they are and keep working without hooks.

## PRs

Each PR is sized for one session and goes through a wrap.

| # | Branch | Contents | Done when |
|---|---|---|---|
| 1 | `docs/m3-milestone-plan` | This doc. | Merged. |
| 2 | `feat/m3-hook-design` | Check the current hook and status line docs for the open questions below and record the answers in `docs/verification/m3-hooks.md`. ADR for the hook set: script runtime, files under `.setup/`, quiet-when-not-set-up rule, off switch, what each hook may and may not do. Test approach for hook scripts (fixture stdin JSON, run from the repo). | Every open question answered from the docs or marked "test in PR N"; ADR merged. |
| 3 | `feat/m3-session-hooks` | `SessionStart` (`startup`, `resume`, `clear`): short status (age of `now.md`, breadcrumb newer than `now.md` → missed wrap, active branch; the PR number is left out, since only the merge guard may call `gh`, ADR 0020). `SessionEnd`: write `.setup/local/breadcrumb.json` (time, branch, transcript path, minimal git summary) inside the ~1.5 s budget. Shared `lib.sh` and the `tests/hooks/` runner (ADR 0020). `start` skill reads the breadcrumb when present and falls back to git when not. `new-project` ignores `.setup/local/`; this repo gets a `.setup/config.yml` so the hooks run here. Adapter notes updated. | Both hooks run on Windows and one POSIX shell; status shows up in a new session; breadcrumb written on exit; tests pass. |
| 4 | `feat/m3-compaction` | `PreCompact`: print instructions for the compaction summary plus a short git snapshot (ADR 0020). Post-compaction reload of `now.md` and the active milestone doc with `SessionStart` `compact`. | After a manual `/compact`, the session can state the next step from `now.md` without being told. |
| 5 | `feat/m3-merge-guard` | `PreToolUse` on the shell tool: when the command is a `gh pr merge`, block (exit 2, with a message telling Claude to run the wrap steps) if `now.md` hasn't changed on the branch since it left the base branch. Respects `wrap.merge: false`. Ignores everything else quickly. | Tests: blocks a merge with `now.md` untouched, allows one with it updated, ignores look-alike commands. |
| 6 | `feat/m3-recovery-wrap` | Recovery reader agent (`hosts/claude/agents/recovery-reader.md`, listed in the manifest `agents` field): it picks the transcripts written after `now.md` last changed (the breadcrumb's path is only a hint, ADR 0023) and summarizes them into decisions, lessons, state changes and loose ends to file. The `start` skill's recovery checkpoint uses it on Claude; other hosts keep the git-only path. | Recovery runs on a real missed wrap and proposes the right items. Done 2026-12-02 as a trial on a real transcript; the genuine missed wrap with the plugin agent loaded moved to PR 9. |
| 7 | `feat/m3-settings-templates` | `hosts/claude/templates/`: `settings.json` (read-only and gate commands allowlisted; push, merge, issue and repo creation deliberately not; `enabledPlugins` and `extraKnownMarketplaces` for collaborators; `statusLine`) and the status line script showing `context_window.used_percentage`. Define the `permissions` keys in `catalog/config.md` (ADR, extends ADR 0017). `new-project` asks the step 10 questions and writes the files with approval. Fill in `P-permissions`. | A new project from the interview gets working settings; no outward-facing command on the allowlist; schema and pattern agree. |
| 8 | `feat/m3-context-nudge` | The status line also writes the used % to a file under `.setup/`; a `UserPromptSubmit` hook reads it and, once per session past the threshold (default 60%), suggests "checkpoint and continue fresh". Config key for the threshold. (Maintainer's choice to include, 2026-11-30.) | Nudge appears once past the threshold and not again in that session; off when the key says so. |
| 9 | `test/m3-end-to-end` | Install locally; on a real project, end a session without wrapping, then start a new one and run the recovery (with `aips:recovery-reader` loaded as a plugin agent); try a merge without the wrap and see it blocked; run a compaction. Record in `docs/verification/m3-end-to-end.md`, fix what it shows, release `0.4.0`. | Both done-when items seen and recorded; M3 marked done in `now.md`. |

Order: 2 → 3 → (4, 5 in either order) → 6 → 7 → 8 → 9. PR 2 settles the runtime every script depends on. The breadcrumb from PR 3 feeds both the recovery (6) and the missed-wrap status. The nudge (8) reads what the status line from 7 writes. 4 and 5 don't depend on each other.

## Open questions for PR 2

Answered 2026-11-30 in [`verification/m3-hooks.md`](../verification/m3-hooks.md); decisions in [ADR 0020](../decisions/0020-claude-hook-set.md). The questions stay below for reference.

1. **Script runtime on Windows.** Which shell runs a `command` hook on Windows, and what can a hook rely on being installed (POSIX sh via Git Bash, PowerShell, Node)? The maintainer works on Windows, so every script must run there and on macOS/Linux. Pick one runtime for all hooks.
2. **PreCompact can't run a skill.** A command hook runs a script, not the model, so it can't run the `checkpoint` skill as plan §8 says. Options to check: write a mechanical snapshot (branch, status, last commits) to `.setup/`; a prompt- or agent-type hook if those exist for `PreCompact`; or rely on the post-compaction reload plus save-as-you-go. Decide and update plan §8.
3. **Post-compaction reload:** `SessionStart` with `compact` or `PostCompact`, and does either one's output reach the model?
4. **Status line script path.** Settings can't come from the plugin, but can the project's `statusLine` command point into the plugin (`${CLAUDE_PLUGIN_ROOT}` or another stable path), or must the script be copied into the project? Same question for the settings template generally.
5. **User-scope installs.** If the plugin is enabled for the user rather than the project, its hooks fire in every folder. Confirm, and make every hook exit silently where there's no `.setup/` or `now.md`.
6. **Merge guard matching.** How `tool_input.command` looks for chained commands (`a && gh pr merge`), and what to do when `gh pr merge <n>` names a PR whose branch isn't checked out (check the PR's head branch, or block and say why).
7. **`UserPromptSubmit` output:** does stdout reach the model as context, and is there a per-session id to remember "already nudged"?
8. **`extraKnownMarketplaces` syntax** for the settings template (flagged in M0 verification).

## Design notes

- **Hooks only remind, check or record** (plan §8). None sends anything outward, and none touches anything outside the project and `.setup/` (AGENTS.md).
- **Quiet when not set up.** No `.setup/` or `now.md` → the hook prints nothing and exits 0. A plugin hook must never get in the way of a project that doesn't use the plugin.
- **Fast and small.** `SessionEnd` has ~1.5 s and can't block; the merge guard starts only for `gh pr merge` (the handler's `if` filter), but that filter is best-effort, so the script still decides "not a merge" before doing any git work. Scripts stay short enough to read in one sitting.
- **Paths from config.** Hooks read `paths.now`, `paths.milestones` and `wrap.merge` from `.setup/config.yml` with the same defaults as the skills (`catalog/config.md`). Absent config uses the defaults.
- **Tool-neutral fallback stays.** The `start` skill keeps its git-based missed-wrap check; the breadcrumb and recovery reader make it better on Claude but aren't required.
- **New `.setup/` files** (breadcrumb, nudge state) are per-user and per-machine: they live in `.setup/local/`, gitignored as a whole (ADR 0020).
- **Silent no-load.** In PR 3's first live check the plugin wasn't enabled for the folder, and a `start` run by hand looked normal, so nothing showed the hooks were missing. Consider having `start` say so when the project has `.setup/` and the host has a session-start event but no status arrived (PR 9 or later).
- **Reload drops the newest log lines.** The compaction reload cuts the milestone doc from the end, which is where the newest log lines sit. If that bites, show the PR table and newest log lines first (PR 9 or later).
- **ADRs:** PR 2 (the hook set; AGENTS.md requires one for a new hook) and PR 7 (the `permissions` keys change the config contract).

## Log

- 2026-11-30: doc written; maintainer chose to include the 60% nudge and only the recovery reader agent.
- 2026-11-30: PR 2: open questions answered from the docs; ADR 0020 (POSIX sh runtime, maintainer's choice; `.setup/local/`; `hooks.enabled`). Left to test: path quoting (PR 3), large reload (PR 4), chained-command matching (PR 5).
- 2026-11-30: PR 3: `SessionStart` status and `SessionEnd` breadcrumb, `lib.sh`, `tests/hooks/run.sh` (16 cases; Git Bash, dash, WSL Ubuntu). Missed wrap = breadcrumb newer than `now.md`'s last commit with uncommitted files or later commits, and `now.md` unchanged since. This repo now has `.setup/config.yml` with the tests as its gate. Path quoting tested. Seen live in the desktop app (Claude Code 2.1.330): the status block reaches the context once `aips@aips` is enabled for the folder (an untracked `.claude/settings.local.json`; registering the marketplace alone loads nothing). `/clear` in that session wrote the breadcrumb (valid JSON, Windows transcript path escaped); its `reason` came through as `other`, not `clear`.
- 2026-11-30: PR 4: `PreCompact` summary instructions and git snapshot (`pre-compact.sh`), `SessionStart` `compact` reload of `now.md` and the active milestone doc (`session-compact.sh`; first link in `now.md` into `paths.milestones`). Live `/compact` in the desktop app: both hooks fired, but a 12.5 KB reload arrived only as a ~2 KB preview (the rest saved to a file), so the reload now stops at 9,000 characters with a pointer to the rest; a second live `/compact` confirmed the reload arrives inline in full and the next step is stated without being told. Tests now 30 cases (Git Bash, dash, WSL Ubuntu).
- 2026-12-01: PR 5: `PreToolUse` merge guard (`merge-guard.sh`; `matcher: "Bash"`, `if: "Bash(gh pr merge *)"` on the handler). Blocks with exit 2 when `paths.now` has no committed change between the branch's merge base with the base branch and `HEAD`; also blocks on the base branch itself, and when a named PR is for another branch or `gh pr view` fails. Base: the named PR's base, else `origin/HEAD`, else `main` or `master`. Respects `wrap.merge: false` and `hooks.enabled: false`. The script checks the command itself too, since the `if` filter is best-effort: quoted text doesn't count, chains and newlines are split, env prefixes and paths to `gh` are allowed; known gap: a merge inside `"$(…)"`. Git runs in the input's `cwd` (worktrees). 51 hook tests (Git Bash, dash, WSL Ubuntu). Commands used beyond ADR 0020's list: `tr` and `awk` (POSIX; `lib.sh` already used `cat` and `rm`). Not yet seen live (needs a new session for the hook to load): left for PR 9.
- 2026-12-01: paused after PR 5. The documentation standard became milestone M3.5 and goes first because it is load-bearing (maintainer). PRs 6–9 resume after it; hooks stay unreleased until PR 9.
- 2026-12-02: PR 6: `aips:recovery-reader` agent (`hosts/claude/agents/recovery-reader.md`, read-only, `sonnet`) and `start` step 3 using it where the host has one. Real transcripts showed the breadcrumb can name the wrong session (an old one closed late while the working session stays open), so the reader picks transcripts by timestamp after `now.md`'s last change, and the `SessionStart` status now prints this session's transcript path (ADR 0023; [`verification/m3-recovery.md`](../verification/m3-recovery.md)). Transcript lines reach 100 KB+, so it uses shell `grep -n` and reads single lines. Trial on the M3.5 PR 6 transcript, scored against what that session filed: right transcripts, state, next step and decisions; one false positive (approvals for a throwaway project's files), fixed in the instructions. Loading as a plugin agent and a genuine missed wrap are left for PR 9.
