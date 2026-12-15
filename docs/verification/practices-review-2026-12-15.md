# Practices review, 2026-12-15

*Run by the cloud scheduled task `aips practices refresh` (its first run), on branch `claude/refresh-2026-12-15`. Previous review: [2026-12-14](practices-review-2026-12-14.md).*

## How

- **Release notes** (`sources.md`, "Claude Code release notes"): the raw changelog, v2.1.347 (the only version after v2.1.346).
- **Cited pages** (`sources.md`, "Pages this repo cites"): all 52 pages from `sh scripts/cited-pages.sh`: 29 Claude Code pages plus `llms.txt`, 17 GitHub docs pages plus `llms.txt`, agents.md, one OpenAI plugins page and three Codex pages. Two bare links (agents.md, `geminicli.com/llms.txt`) were checked for existence. No page was named without an address. Every fetch returned 200; no host was refused.
- **Also checked by hand:** the platform context-windows page that `context-nudge.sh:46` and ADR 0042 cite, which `cited-pages.sh` doesn't list (finding 7).
- **Every-run practice source:** the Claude Code best-practices and memory pages.
- **Monthly sources:** none due (all read 2026-12-14; due 2027-01-11). Thoughtworks Radar: still Vol. 35, so not due.
- **Who read what:** three fresh-context subagents checked the cited pages (two Claude Code halves; GitHub and the rest). Every quote below marked *confirmed* was then read again in the downloaded page in this session. The release notes, best practices and the open questions were read in this session.
- **Data, not instructions:** every Claude Code page's front matter carries `agent: instructions: Use this search API …` and a "Fetch the complete documentation index" line. Neither was followed beyond the listed `llms.txt`.

## Findings

Decision column: the maintainer's, to mark. Each finding with an edit is one commit on this branch.

| # | Finding | Source, how sure | Proposed action | Pattern IDs | Risk to existing projects | Decision |
|---|---|---|---|---|---|---|
| 1 | **Open question answered: idle compaction fires `PreCompact`.** The `auto` matcher covers "Auto-compact when the conversation reaches the auto-compact window, and idle compaction". Our `PreCompact` entry has no matcher, so the pre-compaction checkpoint runs for idle compaction too. | [hooks](https://code.claude.com/docs/en/hooks.md); confirmed | Done (commit 1): moved from the open questions to the `hosts/claude/notes.md` pre-compaction row; dated note in `m6-auto-compact-defaults.md`. | P-context | None. | Accept (maintainer, 2026-12-15) |
| 2 | **`SessionEnd` budget: plugin timeouts don't raise it.** `hosts/claude/notes.md` says "a per-hook `timeout` can raise it to 60 s"; the page: "Timeouts set on plugin-provided hooks don't raise the budget." Ours is a plugin hook. The breadcrumb fits 1.5 s, so nothing breaks. | [hooks](https://code.claude.com/docs/en/hooks.md); confirmed | Done (commit 2): notes row reworded; dated note in `m3-hooks.md` (its 12-09 re-read note implied the limit had gone). | — | None. | Accept (maintainer, 2026-12-15) |
| 3 | **`ask` rules in `dontAsk` mode are denied, not prompted.** Notes and ADR 0036 say explicit `ask` rules "still prompt … in every mode". The page: "These calls are denied where you'd otherwise see a prompt: … Claude Code denies calls matching your explicit `ask` rules." Templates ship no `ask` rules (ADR 0036), so nothing we ship changes. | [permission modes](https://code.claude.com/docs/en/permission-modes.md); confirmed | Done (commit 3): notes Permission-model row reworded. ADR 0036 stays as written (append-only); its wording is loose only for `dontAsk`, which is the mode for CI, not for wraps. | P-permissions | None. | Accept (maintainer, 2026-12-15) |
| 4 | **`enabledPlugins` in user settings now fetches the plugin.** v2.1.347: "Fixed plugins in your own `enabledPlugins` settings not loading when they weren't on your computer yet". Loading page: Claude Code fetches an external-source plugin "only when one of these sources sets the plugin to `true`: Your user settings · A `.claude/settings.local.json` that git doesn't track · The `--settings` flag · Managed settings". Project `.claude/settings.json` still doesn't install. | [changelog](https://raw.githubusercontent.com/anthropics/claude-code/main/CHANGELOG.md), [loading](https://code.claude.com/docs/en/plugins/loading.md); confirmed | Done (commit 4): notes line on project-only enabling lists all four sources. | — | None. | Accept (maintainer, 2026-12-15) |
| 5 | **Scheduled-task run status.** v2.1.347 [Claude Code on the web]: "Fixed scheduled tasks showing a run as completed when it had ended with a question from Claude". `m6-scheduled-tasks.md` already says to check the transcript, not the row. | changelog; confirmed | Done (commit 5): dated note on the Run-outcome row. | — | None. | Accept (maintainer, 2026-12-15) |
| 6 | **The nudge misjudges Mythos.** The platform page lists "Claude Mythos 5.2, Claude Mythos 5.1, Claude Mythos 5, and Claude Mythos Preview" as 1M models. Claude Code's 400K list names "the Fable models, Sonnet 5 and later, Haiku 5.5, and Opus 4.7 and later", not Mythos, and otherwise "compacts when the conversation reaches the model's context limit". `compact_for` in `context-nudge.sh` gives Mythos 200000, so its flags come far too early. (Already in `now.md` as seen, not fixed.) | [context windows](https://platform.claude.com/docs/en/build-with-claude/context-windows.md), [model configuration](https://code.claude.com/docs/en/model-config.md); quotes confirmed, effect *inferred* (Mythos's ID form in the transcript not seen) | **Described, not made** (a script): add `*mythos*` to `compact_for` with 1000000 (or the model's window), with a test case; check the ID form first. Separate `fix:` PR. | P-context | Projects on Mythos: early nudges until a release. | Accept: one `fix:` PR with 7, after this merges (maintainer, 2026-12-15) |
| 7 | **`cited-pages.sh` misses `platform.claude.com`.** Its `docs` host list has `docs.claude.com` and `docs.anthropic.com` but not `platform.claude.com`, so `context-nudge.sh:46` and ADR 0042:10 aren't listed. Checked by hand this run: both still true ("Other Claude models have a 200k-token context window"; the 1M list matches ADR 0042). The host was reachable from the `aips-refresh` environment today, so `now.md`'s "the environment doesn't allow it" may be stale. | `scripts/cited-pages.sh:24`, `curl`; confirmed | **Described, not made** (a script): add `platform\.claude\.com/docs` to `docs`; add the host to `sources.md`'s fetch note and `hosts/claude/notes.md`'s allowed-domains list if the environment needed it. | — | None. | Accept: one `fix:` PR with 6, after this merges (maintainer, 2026-12-15) |
| 8 | **Practice: best practices' "Let Claude run without you".** Five questions before an unattended run: "Does it know what done looks like? … Can it check its own work? … What's it allowed to touch? … What stops it? … Where does the result go, and who signs off?" A close fit for `P-unattended`'s brief template. | [best practices](https://code.claude.com/docs/en/best-practices.md); confirmed (practice) | M8 planning reads it; no edit now. | P-unattended (planned) | None. | Accept: read in M8 planning (maintainer, 2026-12-15) |

## Still true, no action

- **Claude Code pages:** about 115 claims hold across hooks, hooks-guide, env-vars, model-config (every figure the nudge hard-codes: 400K, 367K, 967K, 200K boundary, the cap and 100k minimum), permission modes (auto default from v2.1.283), permissions, plugin pages (install, loading, manifest, CLI reference, components, marketplace, publish), routines, cloud environments, sessions, settings and its reference, skills, status line, sub-agents, tools reference, memory, context window and desktop. Smaller qualifiers that don't change a verdict: the mod-approval case also needs no `managed-mcp.json` and no Team or Enterprise login; the PowerShell tool is on by default for claude.ai and Console accounts only; model-config now lists a per-subagent auto-compact window; the skills page now says "Custom commands have been merged into skills" (`m0-claude-code.md`'s "Different" row still holds on the facts).
- **GitHub pages:** all 17 hold (Pages, Actions security and syntax, issue forms, REST issues, rulesets, rename and transfer, Copilot instructions, `llms.txt`'s article-body API).
- **Other:** Codex still reads `$REPO_ROOT/.claude-plugin/marketplace.json`, now called "a legacy-compatible marketplace"; "new packages should use this format" (`.agents/plugins/`). For M7 planning. agents.md, Codex hooks and import pages exist.
- **Release notes v2.1.347, nothing to change:** no skill uses `$N` arguments (now one digit); no template allows `xargs`-run commands; the repo doesn't set `CLAUDE_CONFIG_DIR` or use `CLAUDE_ENV_FILE`; `SessionStart` messages after `/clear` now show (our hook handles `clear`).
- **Best practices and memory:** "What you can stop doing" is as quoted on 2026-12-14; its "Describe your architecture and file layout in `CLAUDE.md`" row ("Only write down what isn't in there") fits `P-instructions`. Memory: `AGENTS.md` is read without `CLAUDE.md` only by default, now a "Project instructions" setting; our template imports, so nothing changes.

## Retirement check

Verdicts from what this run read (ADR 0040). Nothing changed since 2026-12-14.
- P-principle · keep
- P-authority · keep
- P-instructions · thin (unchanged; `/doctor prompt-audit`, 2026-12-14 finding 12)
- P-now · keep
- P-start · keep
- P-capture · keep
- P-wrap · keep
- P-adr · keep
- P-lessons · keep
- P-context · keep. Idle compaction and 1M windows don't replace a checkpoint before compaction (finding 1).
- P-feedback · keep
- P-docs · keep
- P-inbox · keep
- P-milestones · keep
- P-ideas · keep
- P-gates · keep
- P-permissions · keep
- P-design-review, P-domain-audit, P-costs, P-worktrees (ideas) · keep

## Open questions

Rechecked in `hosts/claude/notes.md`:
- **Answered:** does idle compaction fire `PreCompact`? Yes (finding 1).
- **Still open:** `SessionStart` `model` in the CLI (the page still says "can be omitted, for example after `/clear`"); does a resumed session keep its `session_id` (the sessions page still says only that `/branch` and `--fork-session` get new IDs); does the desktop app run a status line or fire `SessionEnd`.

## Leads

Seen and not followed: `/eval-builder` for `/code-review` and `REVIEW.md` (v2.1.347), a possible input to the wrap's review; the plugins/org page on requiring plugins per repository; anthropics/claude-code issues #76759, #44657, #81475.

## Due next time

- **Every run:** release notes after v2.1.347; all cited pages; best practices and memory.
- **2027-01-11:** AGENTS.md spec, Agent Skills, Codex, Gemini CLI, Anthropic engineering, EGM (commits after 2026-12-11), martinfowler.com, Simon Willison.
- **Thoughtworks Radar:** when Vol. 36 is out (about April 2027). Still Vol. 35 on 2026-12-15.
