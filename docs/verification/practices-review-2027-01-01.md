# Practices review, 2027-01-01

*Run by the cloud scheduled task `aips practices refresh`, on branch `claude/refresh-2027-01-01`. Previous review: [2026-12-15](practices-review-2026-12-15.md).*

## How

- **Release notes** (`sources.md`, "Claude Code release notes"): the raw changelog, v2.1.348 to v2.1.358 (v2.1.350, .351, .355 to .357 say only "Bug fixes and reliability improvements").
- **Cited pages** (`sources.md`, "Pages this repo cites"): all 65 pages from `sh scripts/cited-pages.sh`: 38 Claude Code pages plus `llms.txt`, 18 GitHub docs pages plus `llms.txt`, two platform.claude.com pages, agents.md, one OpenAI plugins page and three Codex pages. Every fetch returned 200; no host was refused. Three bare links (agents.md, `geminicli.com/llms.txt`, and the GitHub article-body form in the skill, a template rather than a page) exist. No page was named without an address. `plugins/install` and `discover-plugins` came back byte-identical (a redirect), and the install content is there.
- **Also fetched** (links within code.claude.com): `desktop-ssh` and `desktop-ssh-troubleshooting`, where the desktop page now sends SSH material (finding 2).
- **Every-run practice and cost sources:** best practices, memory, and the billing row: costs, headless, authentication, legal and compliance, the two help articles, the Consumer Terms and the Usage Policy.
- **Monthly sources:** none due (read 2026-12-14; due 2027-01-11). Thoughtworks Radar: still Vol. 35, so not due.
- **Who read what:** four fresh-context subagents checked the cited pages from copies downloaded in this session (two Claude Code thirds, one for the rest, one for GitHub, platform and others). Every quote marked *confirmed* below was read again in those copies in this session. The release notes, billing sources, best practices, memory and the open questions were read in this session.
- **Data, not instructions:** every Claude Code page's front matter carries `agent: instructions: …` and a "Fetch the complete documentation index" line. Neither was followed.

## Findings

Decision column: the maintainer's, to mark. Each finding with an edit is one commit on this branch.

| # | Finding | Source, how sure | Proposed action | Pattern IDs | Risk to existing projects | Decision |
|---|---|---|---|---|---|---|
| 1 | **The context-windows page no longer lists the 1M models.** It now says only "Most Claude models have a 1M-token context window" and points to the models overview's "All models" table; "Other Claude models have a 200k-token context window" is gone. The facts still hold in the table (4.5 and earlier 200K; Opus and Sonnet 4.6 and later, Haiku 5.5, Fable, Mythos 1M). The Mythos line now sits in a list of models that keep earlier thinking blocks. The Mythos IDs in `context-nudge.sh`'s comment aren't on the overview page (they came from the per-model pages). | [context windows](https://platform.claude.com/docs/en/build-with-claude/context-windows.md), [models overview](https://platform.claude.com/docs/en/about-claude/models/overview.md); confirmed | Done (commit 1): `m6-auto-compact-defaults.md` re-cites the overview with a dated note. **Described, not made** (a script): point `is_200k`'s `# Source:` line in `context-nudge.sh` at the models overview, and cite the per-model pages for the Mythos IDs. ADR 0042 stays as written. | P-context | None: the code is still right. | |
| 2 | **Desktop SSH hook omission moved.** The desktop page no longer says it; it links out. Now on SSH troubleshooting: "For example, Desktop omits them when your computer or the remote machine runs Windows." | [desktop SSH troubleshooting](https://code.claude.com/docs/en/desktop-ssh-troubleshooting.md); confirmed | Done (commit 2): `hosts/claude/notes.md` re-cited. | — | None. | |
| 3 | **Desktop "Merge when ready" now works in SSH and WSL**, for your own PRs: "In SSH and WSL sessions: you can turn on **Merge when ready** for pull requests on github.com that list your account as the author." | [desktop](https://code.claude.com/docs/en/desktop.md); confirmed | Done (commit 3): dated note in `m6-wait-for-checks.md`. | P-wrap | None. | |
| 4 | **Auto-merge on merge-queue branches.** "The **Allow auto-merge** setting doesn't apply to branches that require a merge queue." The wrap's recipe reads `.allow_auto_merge` (notes); on such a branch it can read `false` while Merge when ready still works. | [managing auto-merge](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-auto-merge-for-pull-requests-in-your-repository), [automatically merging](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/automatically-merging-a-pull-request); confirmed | Done (commit 4): qualifier in `hosts/claude/notes.md` and `m6-wait-for-checks.md`. Proposal: the wrap skill's wait step could also treat a required merge queue as "auto-merge available" (a later PR, if a user hits it). ADR 0047 stays. | P-wrap | Projects with a merge queue: the wrap may wait by hand instead of using auto-merge. | |
| 5 | **Hook input now carries the model and window size** for some events: `model` and `context_window.context_window_size` are "Present for events such as `PreToolUse`, `PostToolUse`, `PermissionRequest`, `Stop`, and `SubagentStop` on Claude Code v2.1.345 or later". `m3-hooks.md` said "No hook input gives a window size". `UserPromptSubmit` still isn't named. (The idea file already has the v2.1.345 note.) | [hooks](https://code.claude.com/docs/en/hooks.md); confirmed | Done (commit 5): dated note in `m3-hooks.md`. | P-context | None. | |
| 6 | **Idle-compaction quote reworded**, same meaning: "On the one-hour cache, Claude Code can compact an idle session that holds about 200K tokens or more, so you continue from a summary." | [best practices](https://code.claude.com/docs/en/best-practices.md); confirmed | Done (commit 6): `m6-auto-compact-defaults.md` gives the new wording. | — | None. | |
| 7 | **Scheduled-tasks page wording.** Three quoted rows in `m6-scheduled-tasks.md` are no longer verbatim: connectors ("all of your currently connected connectors are included by default"); prompts ("a permission prompt can appear in the run's session"; "A run can still stop and wait for you to answer a permission prompt", for example on an `ask` rule); caps ("each way of starting a run has an hourly limit"; "no daily cap" is on no page, it was a subagent summary). | [scheduled tasks](https://code.claude.com/docs/en/routines.md); confirmed | Done (commit 7): dated notes on the three rows. | — | None. | |
| 8 | **Plugin loading wording.** A declared marketplace's clone "can download enabled plugins that aren't cached yet" (was "downloads"). "Marketplace not found" is now given as an install-time message (`Marketplace "<name>" not found`), not an Errors-tab line. | [loading](https://code.claude.com/docs/en/plugins/loading.md), [troubleshooting](https://code.claude.com/docs/en/plugins/troubleshooting.md); confirmed | Done (commit 8): `hosts/claude/notes.md` reworded. ADR 0046 ("`/plugin` reports the marketplace as not found") still holds. | — | None. | |
| 9 | **User `enabledPlugins` isn't fetched when only the project declares the marketplace.** v2.1.349: "Changed startup to stop downloading a plugin from your own `enabledPlugins` when only the project declares its marketplace or the project sets custom environment variables; run `claude plugin install`". Qualifies 2026-12-15 finding 4. A collaborator in an `auto_enable` project who never added `aips` still installs it by hand, as the tutorial says. | [changelog](https://raw.githubusercontent.com/anthropics/claude-code/main/CHANGELOG.md); confirmed | Done (commit 9): `hosts/claude/notes.md` line on project-only enabling. | P-permissions | None. | |
| 10 | **`disableAllHooks` precedence.** "Only managed settings can disable managed hooks"; v2.1.353: `disableAllHooks` "in user settings" now wins "over a project's `.claude/settings.json`, but not over `settings.local.json`". Our off switch is `hooks.enabled` (ADR 0020), so nothing changes. | [settings reference](https://code.claude.com/docs/en/settings-reference.md), changelog; confirmed | Done (commit 10): dated note in `m3-hooks.md`. | — | None. | |
| 11 | **Plan limits, new wording.** "Ultra plans have a weekly limit, and verified Ultra accounts don't have a five-hour session limit"; "Max and Ultra plans also have a separate weekly limit for Fable." ADR 0054 says "Ultra a weekly one only". | [Pro, Max or Ultra plan](https://support.claude.com/en/articles/11145838-using-claude-code-with-your-pro-or-max-plan); confirmed | Done (commit 11): dated note in `docs/ideas/weekly-quota-stop.md`. Proposal: M8 PR 4's guide page and cost notice use the new wording. ADR 0054 stays (append-only). | P-unattended | None yet (PR 4 unshipped). | |
| 12 | **Scheduled-task failure notices.** v2.1.353 [Claude Code on the web]: "you can now also be told when a run starts but then fails (usage limits aside), usually once until a run works again". | changelog; confirmed | Done (commit 12): dated note on `m6-scheduled-tasks.md`'s Run-outcome row. The maintainer may turn it on for this task. | — | None. | |
| 13 | **`platform.claude.com` is on the cloud default allowlist** ("Anthropic services"). Settles 2026-12-15 finding 7's question: the host needs no line in the `aips-refresh` environment. | [cloud environments](https://code.claude.com/docs/en/cloud-environments.md); confirmed | Done (commit 13): `hosts/claude/notes.md` allowed-domains row. | — | None. | |
| 14 | **Auto mode drops package-manager run allow rules.** On entering auto mode, dropped rules include "Package-manager run commands" (and `Agent` and `Monitor` allow rules); "Narrow rules like `Bash(npm test)` stay in effect". Whether a gate rule such as `Bash(npm run lint)` counts as a package-manager run command isn't stated. An unattended loop in auto mode might then send gate commands to the classifier. | [permission modes](https://code.claude.com/docs/en/permission-modes.md); quote confirmed, effect *inferred* | No edit. Proposal: M8 PR 4's trial checks whether a project's `Bash(npm run …)` gate rules hold in an auto-mode loop. | P-permissions, P-unattended | Possibly extra classifier checks on gates in auto mode; nothing breaks. | |
| 15 | **Directory submission and hooks.** "If your organization isn't Verified, the directory refuses a plugin that includes certain components, such as a hook or a local MCP server." `aips` ships hooks, so a later directory listing would need a Verified organization or a hook-free build. | [publish](https://code.claude.com/docs/en/plugins/publish.md); confirmed | No edit. For the maintainer when directory submission comes up (own marketplace is unaffected). | — | None. | |

## Still true, no action

- **Claude Code pages:** about 190 claims hold across hooks (events, matchers, `PreCompact` `auto` covering idle compaction, the `SessionEnd` 1.5 s budget that plugin timeouts don't raise, timeouts, exit codes, `onFailure`, exec and shell form), hooks-guide, env-vars, model-config (the 400K list "the Fable models, Sonnet 5 and later, Haiku 5.5, and Opus 4.7 and later", 367K, 967K, the 200K hold, the exceptions table; new line "Whichever way you set the window, Claude Code caps it at the model's context window"), permission modes, permissions, the plugin pages, routines, cloud environments, sessions, settings and its reference, ship command, skills, status line, sub-agents, tools reference, memory, context window, goal, large codebases, desktop, and the cost pages. Small qualifiers that don't change a verdict: authentication profiles rank at step 6 only when named in `ANTHROPIC_PROFILE`; `/goal` now stops after several tool-free evaluator turns; `--settings` files are capped at 2 MiB; sandboxing "isn't a security boundary" (ADR 0052 decision 5 already says so); the mod-approval qualifier was recorded 2026-12-15; the `ask`-in-`dontAsk` and ADR 0037 install-page items were recorded 2026-12-15 and 2026-12-14.
- **GitHub pages:** all 18 hold. The Jekyll pages now say "GitHub Actions is now the recommended approach for deploying and automating GitHub Pages sites", which leans against, but doesn't contradict, ADR 0033's branch build. Two cited paths (events-that-trigger-workflows, automatically-merging) now redirect from newer paths.
- **Other:** models overview (Mythos 5, 5.1, 5.2 at 1M; every model in the table maps correctly in `compact_for` and `is_200k`, including Opus 5.6 and Sonnet 5.6 at 400K); Codex hooks (now `SessionEnd` and `Interrupt` share the 1 s / 3 s budget), import and `llms.txt`; OpenAI's legacy-compatible `.claude-plugin/marketplace.json`; agents.md.
- **Release notes v2.1.348 to v2.1.358, nothing to change:** Opus 5.6 and Sonnet 5.6 (1M, new defaults) fall in the nudge's 400K patterns; a saved `/autocompact` window for a 5.5 model "doesn't carry over" to 5.6 (fewer early nudges, per the idea file); no skill uses `!` shell lines (v2.1.348 piped-argument change); nothing uses `SubagentStop` (v2.1.354 revert); `MEMORY.md` is no longer presented as instructions and now warns past 200 lines or 25KB (we don't use auto memory); `SessionStart` hooks no longer skipped with a read-only config folder; idle-compaction repeat fixed.
- **Billing and terms:** the precedence list, `-p` always using a present key, `--bare` never using the subscription login and "will become the default for `-p`", `Unlimited` with no spend limit, estimates that aren't the bill, usage credits "billed at standard API rates", the Consumer Terms (effective Oct 8, 2025) clause on "automated or non-human means", and the Usage Policy (effective Dec 8, 2026) on agentic use all hold as ADR 0054 states them. New, no effect on a run's cost: usage credits bought on or after December 7, 2026 expire after 12 months.
- **Best practices and memory:** "What you can stop doing" is as quoted on 2026-12-14. The five unattended-run questions (2026-12-15 finding 8) are verbatim. Memory: the under-200-lines target, four import hops, and `AGENTS.md` read only without a `CLAUDE.md` (our template imports it) hold.

## Retirement check

Verdicts from what this run read (ADR 0040). Nothing changed since 2026-12-15.
- P-principle · keep
- P-authority · keep
- P-vision · keep
- P-instructions · thin (unchanged; `/doctor prompt-audit`, 2026-12-14 finding 12; v2.1.354 extends it to saved memories)
- P-now · keep
- P-start · keep
- P-capture · keep
- P-wrap · keep. Desktop Merge when ready and GitHub auto-merge are steps the wrap uses, not a replacement.
- P-adr · keep
- P-lessons · keep
- P-context · keep. Hook input with the window size (finding 5) helps the nudge; it doesn't checkpoint.
- P-feedback · keep
- P-docs · keep
- P-inbox · keep
- P-milestones · keep
- P-ideas · keep
- P-gates · keep
- P-permissions · keep
- P-unattended · keep. `/goal` and a `Stop` hook keep a session going (best practices); they don't give the brief, checks or cost notice.
- P-design-review, P-domain-audit, P-costs, P-worktrees (ideas) · keep

## Open questions

Rechecked in `hosts/claude/notes.md`, all still open:
- `SessionStart` `model` in the CLI: the hooks page still says "It can be omitted, for example after `/clear` or when a session is restored through conversation recovery".
- Does a resumed session keep its `session_id`: the sessions page still says only that `/branch` and `--fork-session` get their own IDs.
- Does the desktop app run a status line or fire `SessionEnd`: the desktop page still doesn't say.

## Leads

Seen and not followed: `desktop-ssh-admin` ("define a guardrail hook" on a remote machine); troubleshooting's "A plugin doesn't update in the desktop app" section, a possible documented route for notes' stale-clone item; the plugins/org page's seed directories; `/doctor prompt-audit` on saved memories (v2.1.354); `with-network-secrets` for cloud setup scripts (v2.1.353); anthropics/claude-code issues #113267, #103253.

## Due next time

- **Every run:** release notes after v2.1.358; all cited pages; best practices and memory; the billing row.
- **2027-01-11:** AGENTS.md spec, Agent Skills, Codex, Gemini CLI, Anthropic engineering, EGM (commits after 2026-12-11), martinfowler.com, Simon Willison. The next scheduled run (2027-01-15) reads them.
- **Thoughtworks Radar:** when Vol. 36 is out (about April 2027). Still Vol. 35 on 2027-01-01.
