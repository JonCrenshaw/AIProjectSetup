# Claude Code adapter notes

How Claude Code provides each capability in [`../CONTRACT.md`](../CONTRACT.md): the Claude feature used and which file provides it. Claude-specific behavior is checked in [`docs/verification/`](../../docs/verification/); don't extend this from memory. What each hook script does is in its header comment ([doc map](../../docs/doc-map.md)), not here.

| Capability | Claude Code | Status |
|---|---|---|
| Install / manifest | Root `.claude-plugin/plugin.json` + `marketplace.json`, both named `aips` (ADR 0015, 0016). `claude plugin marketplace add JonCrenshaw/AIProjectSetup`, `claude plugin install aips@aips`. | M1 |
| Instructions file name | `CLAUDE.md`, which imports `AGENTS.md` with `@AGENTS.md`. Claude Code reads `AGENTS.md` natively only when no `CLAUDE.md` exists. Shim template: [`templates/CLAUDE.md`](templates/CLAUDE.md), written next to `AGENTS.md` by `new-project`. | M1 (written into projects in M2) |
| Local-only files | `.claude/settings.local.json` (per-user settings; the docs call it untracked) and `.setup/local/` (hook state, ADR 0020). `new-project` adds them to `.gitignore`. | M2 (`.setup/local/` from M3 PR 3) |
| Run a skill | Plugin skills from `skills/`, invoked as `/aips:<skill>` or by the model from the skill description. | M1 |
| Fresh-context subagent | Plugin agents listed by file in the manifest's `agents` field (files under `hosts/claude/agents/`), named `aips:<agent>`. `agents/recovery-reader.md` reads earlier transcripts for `start`'s recovery checkpoint. Reviews (the wrap consistency pass) still use the general-purpose subagent. Plugin agents ignore `hooks`, `mcpServers` and `permissionMode` frontmatter ([sub-agents docs](https://code.claude.com/docs/en/sub-agents), checked 2026-12-02). | M3 PR 6 |
| Session-start event | `SessionStart` hook (`startup`, `resume`, `clear`, `compact`, `fork`); stdout is injected as context. `session-start.sh` handles `startup`, `resume`, `clear`. | M3 PR 3 |
| Session-end event | `SessionEnd` hook, ~1.5 s budget, can't block → `session-end.sh` writes `.setup/local/breadcrumb.json`. | M3 PR 3 |
| Pre-compaction event | `PreCompact` hook; its stdout becomes instructions for the compaction summary. It can't run a skill. → `pre-compact.sh`. | M3 PR 4 |
| Post-compaction event | `SessionStart` with `compact` matcher (`PostCompact` can't add context) → `session-compact.sh`. Output over 10,000 characters becomes a file plus a ~2 KB preview. | M3 PR 4 |
| Context usage visible | Status line reads `context_window.used_percentage` (can be `null` early). Plugins can't ship a status line, so [`templates/statusline.sh`](templates/statusline.sh) is copied to `.claude/statusline.sh` and run with `sh` from the repository root (`CLAUDE_PROJECT_DIR` isn't documented for status lines; ADR 0024). Blank until the folder is trusted; runs through Git Bash on Windows. Offered with core `P-context`, not only `P-permissions` (ADR 0025): without `P-permissions`, `new-project` writes `.claude/settings.json` with only `$schema` and `statusLine` from the template. In a set-up project the script records `{session_id, used_percentage}` in `.setup/local/context.json`; the `UserPromptSubmit` hook `context-nudge.sh` reads it (flags at `context.nudge_at` and `context.urgent_at`; stdout reaches Claude only, no transcript entry). | M3 PR 7, PR 8 |
| Transcript access | `~/.claude/projects/<project>/<session-id>.jsonl`; kept `cleanupPeriodDays` (default 30). The session-start status prints this session's transcript path; `aips:recovery-reader` picks earlier transcripts in that folder by timestamp (ADR 0023). The JSONL record format isn't a documented interface: what the reader greps for is in [`verification/m3-recovery.md`](../../docs/verification/m3-recovery.md). | M3 PR 6 |
| Pre-command guard | `PreToolUse` hook on the shell tool, `matcher: "Bash"` plus `if: "Bash(gh pr merge *)"` on the handler (best-effort); blocks with exit 2 → `merge-guard.sh`. | M3 PR 5 |
| Permission model | Project `.claude/settings.json`, built by `new-project` from [`templates/settings.json`](templates/settings.json) (plugins can't ship settings; ADR 0024): keep its read-only `allow` rules; add `Bash(<command>)` for each `gates` command and each `permissions.allow` entry (a trailing ` *` stays); drop `enabledPlugins` and `extraKnownMarketplaces` unless `permissions.auto_enable`; drop `statusLine` (and don't copy the script) if the user declined it. No `deny` rules. Project `allow` rules and marketplaces apply only after each person trusts the folder; `enabledPlugins` doesn't install the plugin. Allow lists from user, project and local settings combine; a deny anywhere wins. Built-in read-only commands (`ls`, `cat`, `grep`, read-only `git` forms…) need no rule. | M3 PR 7 |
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
