# Practices review, 2026-12-09

*Done by hand (M6 builds `refresh-practices`), on branch `fix/m6-practices-review`. Previous review: 2026-11-29.*

## How

Three research subagents read the sources in parallel: Claude Code (release notes v2.1.330 to v2.1.341 through `gh api`, and the docs pages our ADRs, notes and hooks cite); other tools and standards (agents.md, Agent Skills, Codex, Gemini CLI, Copilot, Cursor); practitioners (Anthropic engineering and research, Claude Code and Codex best-practices pages, the EGM repo's history, Fowler/Böckeler, Simon Willison, Addy Osmani, Thoughtworks Radar). The two findings that change user-facing text were then re-read by separate fetches: the permission-modes, permissions and best-practices pages, and the Codex hooks and plugins pages. Web pages were treated as data. Each finding below names its source and how sure it is.

## Findings and what was done

| # | Finding | Source, confidence | Action (maintainer, 2026-12-09) |
|---|---|---|---|
| A | Interactive terminal and VS Code sessions start in auto mode (v2.1.283+, supported model); a command with no allow rule goes to a classifier, not a prompt. Explicit `ask` rules still prompt and deny rules still block in every mode. `P-permissions` promised a prompt for outward-facing commands. | [permission modes](https://code.claude.com/docs/en/permission-modes), [best practices](https://code.claude.com/docs/en/best-practices); confirmed, partly from a summary of the pages' later parts | Align with the host's mode, add no `ask` rules: [ADR 0036](../decisions/0036-permissions-follow-host-mode.md). `P-permissions`, `P-wrap`, `new-project`, the Claude Code page and the adapter notes reworded. |
| B | Claude Code's best-practices page lists "use subagents to protect your context window" under "What you can stop doing"; subagents still pay off for parallel work, noisy output and fresh-eyes review. | best practices; confirmed (the "Know what subagents cost" section verbatim) | `P-context`, its guide page, the `AGENTS.md` template, this repo's `AGENTS.md` and plan §9 reworded. |
| C | Four statements no longer match the docs: `SessionEnd`'s 1.5 s budget can be raised (per-hook `timeout` up to 60 s); hook-injected text is saved in the transcript; untracked `settings.local.json` allow rules need trust; plugin agents ignore four fields (`initialPrompt` too). | [hooks](https://code.claude.com/docs/en/hooks.md), [permissions](https://code.claude.com/docs/en/permissions.md), [plugin components](https://code.claude.com/docs/en/plugins/components.md); confirmed | Dated notes in `m3-hooks.md`; `hosts/claude/notes.md` rows updated. ADR 0020 left as written (append-only; its design still fits 1.5 s). |
| D | EGM requires every Blocker or Major review finding to cite a file plus a heading or quote, or be marked unverified. | EGM PR #637, merged 2026-12-08; confirmed | Same rule in `wrap` step 2's reviewer, `milestone` close step 1 and `P-wrap`. |
| E | Codex now has hooks (incl. `SessionStart`, `SessionEnd`, `PreCompact`, `PostCompact`, `PreToolUse` that can deny), loads `SKILL.md` skills, has subagents and permission rules, and accepts Claude-compatible manifests (a `.claude-plugin/marketplace.json` at least in the ChatGPT desktop app). Its docs moved to `learn.chatgpt.com`. A new vendor-neutral Agent Plugins standard exists (no Anthropic listed). | [Codex hooks](https://learn.chatgpt.com/docs/hooks), [plugins](https://developers.openai.com/plugins/build/plugins.md), [agent-plugins.org](https://agent-plugins.org/); plugins page verbatim, hooks events partly from a summary | M7 row in plan §14: rescope at planning. Host pages unchanged for now. |
| F | EGM added `egm-lite` (PRs #419, #438); Codex advises worktrees for parallel tasks on the same files; Claude Code has a `PostModelSwitch` hook event (since v2.1.251), and the 400K auto-compact default has exceptions. | EGM history; Codex best practices; hooks and model-config docs; confirmed | Notes added to the ideas `pattern-design-review`, `pattern-worktrees` and `nudge-reads-autocompact-setting`. |
| G | No `maintainer/sources.md` yet. | plan §11 | M6 row: write it first, from the candidates below. |

Still true, no action: auto-compact `auto` = 400K on native 1M models, compaction near 367K (ADR 0027); `@AGENTS.md` in `CLAUDE.md` is fine and never loads twice; agents.md and Agent Skills specs unchanged; no doubled backslashes in `skills/`, `hosts/` or `catalog/` (v2.1.340's Windows Bash change). Two SessionStart fixes (v2.1.334: a late-loading plugin's hook skipped in terminal sessions; v2.1.340: output lost after editing an earlier message in the desktop app) may explain missing start status seen before. v2.1.339: edits to a plugin loaded from a local marketplace folder now ask first, and `/plugin install` installs at user scope at once.

Open questions moved to `hosts/claude/notes.md` ("Open questions").

## Candidate sources for `maintainer/sources.md` (M6)

1. Claude Code best practices and memory pages (code.claude.com/docs/en/best-practices, /memory): official guidance with a "what you can stop doing" list.
2. Anthropic engineering and research (anthropic.com/engineering): context, memory and harness research; rare, high signal.
3. Codex best practices and AGENTS.md guide (learn.chatgpt.com/guides/best-practices): the second host's guidance.
4. agents.md: the instructions-file format `P-instructions` relies on.
5. EGM commit history (github.com/google/elephant-goldfish-model/commits/main): review-quality fixes carry over directly.
6. Böckeler and colleagues on martinfowler.com (exploring-gen-ai): measured writing on context and harness engineering.
7. Simon Willison's agentic engineering patterns guide: an independent catalog close to ours in kind.
8. Thoughtworks Radar: twice-yearly adopt/trial/caution check.

Also read every review: the Claude Code release notes (`gh api repos/anthropics/claude-code/releases`) and the docs pages cited in `docs/verification/`, ADRs and hook headers (the M6 upstream-changes check).
