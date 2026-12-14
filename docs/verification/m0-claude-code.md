# M0 verification: Claude Code behavior

*Checked 2026-11-29 against code.claude.com docs. Re-check anything here before relying on it if it's more than a few months old.*

Sources: [hooks](https://code.claude.com/docs/en/hooks.md), [plugin manifest](https://code.claude.com/docs/en/plugins/manifest-reference.md), [plugin components](https://code.claude.com/docs/en/plugins/components.md), [marketplaces](https://code.claude.com/docs/en/plugins/create-marketplace.md), [publishing](https://code.claude.com/docs/en/plugins/publish.md), [loading](https://code.claude.com/docs/en/plugins/loading.md), [skills](https://code.claude.com/docs/en/skills.md), [memory](https://code.claude.com/docs/en/memory.md), [sessions](https://code.claude.com/docs/en/sessions.md), [context window](https://code.claude.com/docs/en/context-window.md), [status line](https://code.claude.com/docs/en/statusline.md).

## Results

> **Correction (M1, ADR 0016):** the manifest `agents` field takes `.md` file paths, not a directory; row "Manifest location / custom paths" below is wrong on that point. The plugin and marketplace are now named `aips`, not `aiprojectsetup`.

| Plan assumption | Result | Effect on the plan |
|---|---|---|
| `SessionStart` hook, incl. after compaction | ✅ Matchers: `startup`, `resume`, `clear`, `compact`, `fork`. Stdout (or `additionalContext` JSON) is injected as context. | As planned. |
| `PreCompact` hook | ✅ Matchers `manual`, `auto`. A `PostCompact` hook also exists. | Use `PreCompact` for the checkpoint; `PostCompact` or `SessionStart(compact)` for the reload. |
| `SessionEnd` hook can run a command | ✅ But with a **~1.5 s budget**, and it can't block. | Breadcrumb script must be fast: timestamp, branch, transcript path. Skip slow git calls or keep them minimal. |
| `PreToolUse` can inspect and block a Bash command | ✅ `tool_input.command`; block with exit 2 or `permissionDecision: "deny"` JSON. | Merge guard works as planned. |
| Hook input includes transcript path | ✅ `transcript_path`, `cwd`, `session_id`, `hook_event_name`, … | Breadcrumb can record the transcript path. |
| Plugins can ship hooks, agents, skills | ✅ Also commands, MCP, LSP, output styles, monitors, bin. | As planned. |
| Plugins can ship settings or status line config | ❌ Not in the component list. | Settings and status line become **templates the `new-project` / `retrofit` skills write into the project** (with approval), not plugin components. |
| Manifest location / custom paths | ✅ `.claude-plugin/plugin.json` at the plugin root; components at the plugin root. Path fields must start with `./` and stay inside the plugin. `skills` adds to the default `skills/`; `agents` replaces the default; `hooks` merges. | **Resolved:** the repo root is the plugin root. Root `.claude-plugin/` holds the manifest and marketplace; shared `skills/` is found by default; manifest points `agents` → `./hosts/claude/agents/` and `hooks` → `./hosts/claude/hooks/hooks.json`. |
| `${CLAUDE_PLUGIN_ROOT}` | ✅ Plus `${CLAUDE_PLUGIN_DATA}` (persists across updates) and `${CLAUDE_PROJECT_DIR}`. | Use in hook commands and skills. |
| Install commands | ✅ `claude plugin marketplace add owner/repo`; `claude plugin install name@marketplace [--scope project\|user\|local]`. | Marketplace name and plugin name must match: both `aiprojectsetup`. Reserved prefixes (`claude-`, `anthropic-`, …) don't affect us. |
| Skill namespacing | ✅ `/<plugin>:<skill>`, e.g. `/aiprojectsetup:wrap`. | Long. Consider a shorter plugin name, or rely on the model offering skills. Open question for M1. |
| Project auto-enable for collaborators | ✅ `enabledPlugins: {"name@marketplace": true}` and `extraKnownMarketplaces` in `.claude/settings.json`. Collaborators must trust the folder first. | As planned. (Re-read 2026-12-14, [plugins/loading](https://code.claude.com/docs/en/plugins/loading.md): enabling isn't installing: "a plugin enabled only in your project's `.claude/settings.json` doesn't load at session start until you install it on your machine"; `hosts/claude/notes.md` already says so.) Confirm exact `extraKnownMarketplaces` syntax in settings reference when writing the template. |
| Skill frontmatter | ✅ `name`, `description`, `when_to_use`, `disable-model-invocation`, `user-invocable`, `allowed-tools`, `context: fork`, `hooks`, `paths`, … | `wrap` keeps model invocation on (so Claude can offer it) but its body requires a yes before git steps. |
| `.claude/commands/` merged into skills | ⚠️ Different: commands still work separately; skills are preferred for new work. | `retrofit` *offers* converting commands to skills; it's not required. |
| Transcripts and retention | ✅ `~/.claude/projects/<project>/<session-id>.jsonl`; `cleanupPeriodDays`, default 30 days. | Recovery wrap works for gaps under ~30 days, then falls back to git. |
| Compaction instructions in `CLAUDE.md` are honored | ❌ Not documented. `/compact <instructions>` and Pre/PostCompact hooks are. Root `CLAUDE.md` is re-injected after compaction. | **Dropped** from the plan. Rely on the checkpoint-before / reload-after hooks. |
| Path-scoped rules | ✅ `.claude/rules/*.md` with `paths:` globs. | Lesson routing step 3 can use these. |
| `@AGENTS.md` import in `CLAUDE.md` | ✅ Imports supported (max depth 4). Claude Code also reads `AGENTS.md` natively, but only when no `CLAUDE.md` exists. | Pattern stays: content in `AGENTS.md`, `CLAUDE.md` imports it. |
| Status line can show context usage | ✅ `context_window.used_percentage` on stdin. | Status line template shows it. A status line can't inject context, so the ~60% nudge needs a workaround (e.g. status line writes the % to a file that a prompt-submit hook reads). Design in M3. |
| Public Claude plugin directory | ✅ Self-hosted marketplace needs no approval. Anthropic's directory takes submissions at claude.ai/directory/manage (paid plan; validate with `claude plugin validate --strict`). | GitHub marketplace first; directory submission later, optional. |
