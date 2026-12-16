# 0024. `permissions` keys and the Claude settings templates

- Status: Partly superseded by 0025 (the status line is offered with P-context, not only P-permissions) and 0036 (no ask or deny rules because the host's mode decides what prompts; the wrap's yes is the approval); extended by [0046](0046-retrofit-host-settings-and-auto-update.md) (`retrofit` keeps existing settings files current; a third key, `permissions.auto_update`)
- Date: 2026-12-02
- Extends: [0017](0017-config-schema.md) (fills the reserved `permissions` section)

## Context
ADR 0017 reserved a `permissions` section in `.setup/config.yml` for the host settings answers, to be defined in M3 together with the files that read it. M3 PR 7 writes those files for Claude Code: a project `.claude/settings.json` (permission allowlist, plugin auto-enable for collaborators, status line) and the status line script. Plugins can't ship settings or a status line, so these are templates `new-project` copies into the project with approval ([verification](../verification/m3-hooks.md), rows 4 and 8).

The docs, re-read for this PR (2026-12-02), add these constraints:
- Claude Code already runs some read-only commands without a prompt: `ls`, `cat`, `head`, `grep`, `find`, `diff` and others, plus "read-only forms of `git`" (which forms isn't listed). File reads and searches in the project need no approval either.
- A project's `allow` rules and `extraKnownMarketplaces` apply only after each person trusts the folder. `enabledPlugins` turns a plugin on but doesn't install it. Allow lists from different scopes are combined, and a deny rule at any scope beats an allow rule.
- An allow rule never covers a chained command: every subcommand must be allowed.
- The status line runs through Git Bash on Windows (PowerShell if there's no Git Bash), stays blank until the folder is trusted, and gets `context_window.used_percentage` on stdin (it can be `null` early on). `CLAUDE_PROJECT_DIR` is a hook variable. The docs say nothing about it for the status line, or about the status line command's working directory, and it isn't in Claude Code's own environment.

Options for the keys (maintainer's choice, 2026-12-02): two tool-neutral keys; no keys, so the settings file is the only record; or two keys plus a status line flag.

## Decision
- **Two keys** in `permissions`, both optional:
  - `permissions.allow`: list of commands to allow besides the read-only set and the `gates`, written tool-neutrally (`npm run lint`; a trailing ` *` means "with any arguments"). Default `[]`.
  - `permissions.auto_enable`: boolean, default `false`. `true` means the host settings turn the plugin on for everyone who opens the folder.
  - They are tool-neutral, so another host's adapter, or `retrofit` (M6), can rebuild its own settings file from them. The status line has no key: it's a host feature with nothing tool-neutral to record.
- **The allowlist** comes from three sources: a fixed read-only set in the host template, one exact rule per `gates` command, and `permissions.allow`. The read-only set covers what the built-in list may not: the read-only `git` commands the skills use (`status`, `diff`, `log`, `show`, `rev-parse`, `ls-files`, `merge-base`, `branch --show-current`) and read-only `gh pr`/`gh run` views. Overlap with the built-in list does no harm. **Never allowed**, in the template or from `permissions.allow`: push, merge, release, publishing, creating issues or comments, creating repositories or changing their visibility, sending messages, deleting remote data. Local `git add`, `commit` and `checkout` stay off too, since commits happen only in a wrap with a yes. No `deny` rules: a deny would block the action even after the user approves it, and the prompt is meant to be the approval.
- **Auto-enable** writes `enabledPlugins` (`aips@aips`) and `extraKnownMarketplaces` (the plugin's GitHub repository). `new-project` suggests it when `project.team` is `shared` or the repository is public, and says that collaborators must trust the folder and install the plugin.
- **Status line**: a POSIX sh script copied to `.claude/statusline.sh` (sh because ADR 0020 already requires it for hooks). It shows the model name and context used, with no `jq`. The command finds the script from the repository root: `sh "$(git rev-parse --show-toplevel 2>/dev/null || pwd)/.claude/statusline.sh"`. That works from any subfolder or worktree, without depending on the undocumented working directory. PR 8 adds the write for the context nudge.
- **Templates live in `hosts/claude/templates/`**: `settings.json` is a full example, not a file of placeholders (JSON has no comments, and "no answer, no line" would leave stray commas). `new-project` keeps what applies, adds the gate and `permissions.allow` rules, and checks that the result is valid JSON.
- `new-project` writes these only when `P-permissions` is on, the host has an adapter with a settings template, and the user approves the file list.

## Consequences
- The allowlist only takes effect once each person trusts the folder. Until then they see prompts, which is the safe direction.
- When `gates` changes later (for example `wrap` step 5 adding one), the host allowlist doesn't follow by itself. `retrofit` (M6) can rebuild it from the keys; until then a new gate prompts once, and the user can approve it.
- Whether the status line command finds the script, and whether the status line shows in the desktop app, is checked live in PR 9.
- Changing either key's default changes generated settings, so it needs an ADR.
