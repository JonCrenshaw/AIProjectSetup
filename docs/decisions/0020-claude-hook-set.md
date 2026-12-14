# 0020. Claude hook set: runtime, files, and limits

- Status: Partly superseded by 0025 (the nudge: two flags, once per climb) and 0032 (the command and config lists; the session-start feedback line); amended by 0041 (the merge guard fails open)
- Date: 2026-11-30

## Context
M3 adds the plugin's first hooks on Claude Code: session start and end, compaction, a merge guard, and a context nudge ([milestone](../milestones/m3-claude-hooks.md)). Hooks run code on the user's machine in every session where the plugin is enabled, including projects that never ran the setup. They need one runtime that works on Windows, macOS and Linux; a clear place for the per-machine files they write; a rule for staying out of the way; an off switch; and limits on what they may do. The doc answers behind this are in [`verification/m3-hooks.md`](../verification/m3-hooks.md).

Runtime options: POSIX sh (Git Bash on Windows), PowerShell, or Node run without a shell. Claude Code runs shell-form hooks with Git Bash on Windows and falls back to PowerShell without it; it promises neither Node nor jq.

## Decision

**Runtime.** Every hook is a POSIX sh script (no bash-only syntax, since `sh` is dash on some Linux systems), run in shell form: `sh "${CLAUDE_PLUGIN_ROOT}/hosts/claude/hooks/<name>.sh"`. Scripts may use `sh`, `sed`, `grep`, `date`, `mkdir`, `mv` and `git`; only the merge guard may call `gh`. No jq: input fields are read with `sed`, which is enough for the flat fields we need. Git is already required by the process, and Git for Windows includes Git Bash. (Maintainer's choice over Node, 2026-11-30.)

**Files.**
- Plugin side: `hosts/claude/hooks/hooks.json` and one script per hook next to it, plus a shared `lib.sh` (finding the project, reading config, the quiet check).
- Project side: per-machine state goes in **`.setup/local/`**, which is gitignored as a whole: `breadcrumb.json` (PR 3), the context percentage the status line writes and the nudge state (PR 8). One ignore line covers the files to come. This replaces `.setup/breadcrumb.json` in plan §3 and §8.
- Files written atomically (write a temp file in the same folder, then `mv`), since a status line run can be cancelled midway.

**Quiet when not set up.** A hook acts only when `$CLAUDE_PROJECT_DIR/.setup/` exists. Otherwise it prints nothing and exits 0. A user-scope install fires hooks in every folder, so this rule is what keeps the plugin out of other projects. Within a set-up project, a hook whose files are missing (no `now.md`, no breadcrumb) also says nothing about them.

**Off switch.** A new config key `hooks.enabled` (boolean, default `true`) in `.setup/config.yml`; `false` makes every hook exit 0 silently. The merge guard also respects `wrap.merge: false`. Claude Code's `disableAllHooks` stays available but turns off every hook and the status line, so it isn't our switch.

**Config.** Hooks read `paths.now`, `paths.milestones`, `wrap.merge` and `hooks.enabled` with the defaults in [`catalog/config.md`](../../catalog/config.md). The sed reader handles plain two-level `key: value` YAML; anything it can't read falls back to the default.

**Exit codes.** Only 0, or 2 where a hook blocks on purpose. Any other code is a bug: Claude Code shows it as an error notice.

**What each hook does, and may not do:**

| Hook | Does | May not |
|---|---|---|
| `SessionStart` `startup`, `resume`, `clear` | Prints a short status: age of `now.md`, breadcrumb newer than `now.md` (missed wrap), branch. Slot for the feedback count (M4). | Write files, call the network. |
| `SessionStart` `compact` | Prints `now.md` and the active milestone doc so they're in context after compaction. | Write files. |
| `PreCompact` | Prints instructions for the compaction summary (keep the current step, unfiled decisions and lessons, files changed) and a short git snapshot. A command hook can't run the `checkpoint` skill, and prompt and agent hooks aren't allowed on this event. | Block compaction, write files. |
| `SessionEnd` | Writes `.setup/local/breadcrumb.json`: time, branch, transcript path, minimal git summary. Fits the 1.5 s budget. | Call the network, run slow git commands. |
| `PreToolUse` merge guard | Starts only for `gh pr merge` (`matcher: "Bash"`, `if: "Bash(gh pr merge *)"`). Blocks with exit 2 when `paths.now` hasn't changed on the branch since it left the base branch, telling Claude to run the wrap. If the command names a PR, it looks up that PR's head branch with `gh`; if that isn't the checked-out branch, or the lookup fails, it blocks and says why (check out the branch and wrap there, or merge it yourself). | Touch anything; its only network call is that read-only lookup. |
| `UserPromptSubmit` nudge | Once per `session_id`, past the threshold, suggests "checkpoint and continue fresh" (PR 8). | Block prompts. |

All hooks: only remind, check or record; send nothing outward; write nothing outside `.setup/local/` (plan §8, AGENTS.md).

**Tests.** `tests/hooks/` holds fixture stdin JSON per case and a POSIX sh runner (`sh tests/hooks/run.sh`) that builds a throwaway git repo for each case, runs the script with the fixture on stdin and `CLAUDE_PROJECT_DIR` set, and checks the exit code and output. It runs from the repo on Windows (Git Bash) and macOS/Linux, and becomes this repo's first gate.

## Consequences
- No new install requirement beyond git; Windows users without Git Bash get error notices from the hooks, and the skills' tool-neutral fallbacks keep working. The README's Requirements list says so.
- JSON handling stays simple only while input fields stay flat. A hook that needs nested or escaped values (like a command string with quotes) treats the raw text conservatively; if that stops being enough, revisit the runtime in a new ADR.
- `hooks.enabled` changes the config contract: added to `catalog/config.md` now.
- This repo has no `.setup/` of its own, so the hooks would stay quiet here. Dogfooding needs a `.setup/config.yml` in this repo (PR 3).
- `new-project` must add `.setup/local/` to the project's `.gitignore` (via the adapter's local-only files).
- Status line and settings templates are copied into projects, not pointed into the plugin (verification row 4); covered when PR 7 writes them.
