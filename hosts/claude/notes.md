# Claude Code adapter notes

How Claude Code provides each capability in [`../CONTRACT.md`](../CONTRACT.md). Claude-specific behavior is checked in [`docs/verification/`](../../docs/verification/); don't extend this from memory.

| Capability | Claude Code | Status |
|---|---|---|
| Install / manifest | Root `.claude-plugin/plugin.json` + `marketplace.json`, both named `aips` (ADR 0015, 0016). `claude plugin marketplace add JonCrenshaw/AIProjectSetup`, `claude plugin install aips@aips`. | M1 |
| Instructions file name | `CLAUDE.md`, which imports `AGENTS.md` with `@AGENTS.md`. Claude Code reads `AGENTS.md` natively only when no `CLAUDE.md` exists. Shim template: [`templates/CLAUDE.md`](templates/CLAUDE.md), written next to `AGENTS.md` by `new-project`. | M1 (written into projects in M2) |
| Local-only files | `.claude/settings.local.json` (per-user settings; the docs call it untracked) and `.setup/local/` (hook state, ADR 0020). `new-project` adds them to `.gitignore`. | M2 (`.setup/local/` from M3 PR 3) |
| Run a skill | Plugin skills from `skills/`, invoked as `/aips:<skill>` or by the model from the skill description. | M1 |
| Fresh-context subagent | Plugin agents listed by file in the manifest's `agents` field (files under `hosts/claude/agents/`). Until those exist, the general-purpose subagent. | Agents later |
| Session-start event | `SessionStart` hook (`startup`, `resume`, `clear`, `compact`, `fork`); stdout is injected as context. `session-start.sh` prints the status for `startup`, `resume`, `clear`: branch, uncommitted files, age of `now.md`, commits since it changed, and a missed-wrap warning from the breadcrumb. | M3 PR 3 |
| Session-end event | `SessionEnd` hook → `session-end.sh` writes `.setup/local/breadcrumb.json` (time, epoch, session id, reason, branch, HEAD commit time, uncommitted count, transcript path). ~1.5 s budget, can't block. Missed wrap = breadcrumb newer than `now.md`'s last commit, with uncommitted files or commits after it, and `now.md` not changed since. | M3 PR 3 |
| Pre-compaction event | `PreCompact` hook; its stdout becomes instructions for the compaction summary. It can't run a skill. `pre-compact.sh` asks the summary to keep the current step, unfiled decisions and lessons, changed files and relevant results, and adds a git snapshot (branch, up to 20 status lines, last 3 commits). Writes nothing, never blocks. | M3 PR 4 |
| Post-compaction event | `SessionStart` with `compact` matcher (`PostCompact` can't add context) → `session-compact.sh` prints `now.md` and the active milestone doc: the first link in `now.md` that resolves to a file in `paths.milestones`. Output over 10,000 characters becomes a file plus a ~2 KB preview, so the script stops at 9,000 characters with a pointer to the rest. | M3 PR 4 |
| Context usage visible | Status line reads `context_window.used_percentage`. Plugins can't ship a status line: it's a template written into the project. | M3 |
| Transcript access | `~/.claude/projects/<project>/<session-id>.jsonl`; kept `cleanupPeriodDays` (default 30). | M3 (recovery) |
| Pre-command guard | `PreToolUse` hook on the shell tool: `merge-guard.sh`, `matcher: "Bash"` plus `if: "Bash(gh pr merge *)"` on the handler (best-effort, so the script re-checks the command); git runs in the input's `cwd`; blocks with exit 2. | M3 PR 5 |
| Permission model | `.claude/settings.json` allowlists, written as templates (plugins can't ship settings). Push, merge and issue creation stay off the list. | M3 |
| Persistent memory | Auto memory exists. Project facts and decisions belong in project docs, which every tool and collaborator can read; memory is for per-user preferences. | Note only |

## Hooks file

`hooks/hooks.json` must wrap the event map in a top-level `"hooks"` key. Commands should use `${CLAUDE_PLUGIN_ROOT}` for plugin paths and `${CLAUDE_PROJECT_DIR}` for the project. Scripts are POSIX sh, run as `sh "${CLAUDE_PLUGIN_ROOT}/hosts/claude/hooks/<name>.sh"`; rules in ADR 0020, doc answers in [`verification/m3-hooks.md`](../../docs/verification/m3-hooks.md). Each script finds `lib.sh` next to itself from `$0` (backslashes turned into slashes for Windows paths). Tests: `sh tests/hooks/run.sh` from the repo root (this repo's gate).

## Install and update (docs checked 2026-11-30)

From the [plugin docs](https://code.claude.com/docs/en/discover-plugins) and [loading docs](https://code.claude.com/docs/en/plugins/loading):
- Marketplace plugins are copied to `cache/<marketplace>/<plugin>/<version>/` at install. `claude plugin update` and auto-update replace the copy only when the computed version changes, so **a pinned `version` in `plugin.json` keeps users on the old copy until we change it**.
- Exception: relative-path plugins (`"source": "./"`) in a marketplace added from a *local directory* load in place. Edits take effect at the next session or `/reload-plugins`, with no version bump needed. That's the maintainer's dogfooding setup. Seen working 2026-11-30: a desktop session in a new folder with only `settings.local.json` enabling `aips@aips` listed `new-project`, a skill added after the cached `0.1.0` copy was made.
- Auto-update is off by default for third-party marketplaces.
- A plugin enabled only in a project's `.claude/settings.json` doesn't load until it's installed on that machine ("isn't installed here" in `/plugin` Errors). An untracked `.claude/settings.local.json` set to `true` does let Claude Code fetch it.
- Desktop app: **+** → **Add plugins** installs from known marketplaces. No desktop menu for *adding* a marketplace is documented.

## Validation

`claude plugin validate .` from the repo root. `--strict` fails on this repo's own `CLAUDE.md` at the plugin root (ADR 0016); use non-strict.
