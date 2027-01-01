# M6 verification: cloud scheduled tasks and fetching docs

*Checked 2026-12-10 against code.claude.com docs: a research subagent read them, then the quotes the design rests on were rechecked with `curl`. Scheduled tasks are a research preview, so recheck before relying on anything here (each practices review does). Decisions that follow are in [ADR 0037](../decisions/0037-practices-refresh-design.md).*

Sources: [scheduled tasks](https://code.claude.com/docs/en/routines.md) (formerly routines), [cloud environments](https://code.claude.com/docs/en/cloud-environments.md), [skills](https://code.claude.com/docs/en/skills.md), [installing plugins](https://code.claude.com/docs/en/plugins/install.md).

**How sure:** *confirmed* means quoted from the page with `curl`. *Subagent* means it was read by the subagent and not rechecked.

## Scheduled tasks

| Fact | Detail | How sure | Effect |
|---|---|---|---|
| Setup and triggers | Created from the web, the desktop app or `/schedule` in the CLI. Triggers: a schedule (cron in UTC, or one-off), an API call, GitHub events. Each run clones the chosen repositories and starts in auto mode. (v2.1.345, [changelog](https://raw.githubusercontent.com/anthropics/claude-code/main/CHANGELOG.md): "Fixed subagents in a scheduled task getting the whole task and sometimes doing all of it"; a refresh that splits pages among subagents needs v2.1.345 or later.) Commits and PRs appear as the task's owner. | Subagent | PR 8 sets it up; the prompt points at the skill file. |
| Interval | Cron expressions running "more often than once per hour are rejected". | Confirmed | Every 14 days is far inside it. |
| Cost | Runs "draw down subscription usage the same way interactive sessions do". There are hourly caps on runs, and no daily cap. (Re-read 2027-01-01: "each way of starting a run has an hourly limit"; the page says nothing about a daily cap either way.) | Confirmed (usage); subagent (caps) | Cost is small at one run per 14 days. |
| Branches | "Claude pushes its work to a branch prefixed with `claude/` unless your prompt directs it to push to another branch." The proxy "doesn't limit which branches a push can update" and rejects deletions and tag pushes. GitHub rules apply to the owner's access, so "a rule that access can bypass doesn't block a run's push". | Confirmed | `claude/` is a default, not a guard. PR 8 decides a no-bypass ruleset on `main`. |
| `gh` in a cloud task | `gh pr` and `gh issue` get a 403, because GraphQL is blocked. The REST fallback, `gh api repos/{owner}/{repo}/...`, works. | Confirmed | The skill opens PRs through REST. |
| Other repositories | "An API request for another repository gets a 403", including archive downloads of public repos. | Confirmed | Release notes come from `raw.githubusercontent.com`, and EGM from its `.atom` feed (`maintainer/sources.md`). |
| Network | New environments start at "Limited". The default allowlist includes `code.claude.com`, `github.com` and `raw.githubusercontent.com`. Other hosts go in the environment's allowed domains (`*.` wildcards work). | Confirmed (Limited); subagent (allowlist contents) | PR 8 adds the remaining hosts from `sources.md`. |
| What loads | The repo's `CLAUDE.md`, `.claude/skills/` and the `.claude/settings.json` hooks load as "part of the clone". Skills are found only under `.claude/skills/` (or nested ones, or `--add-dir`). Marketplaces declared in the repo's settings don't load in Anthropic-hosted environments; plugins for cloud sessions are added at claude.ai. (Re-read 2026-12-14: the [skills](https://code.claude.com/docs/en/skills.md) page now also lists skills "enabled for your claude.ai account" for cloud sessions. The marketplace claim is on [plugins/loading](https://code.claude.com/docs/en/plugins/loading.md): "An Anthropic-hosted cloud session doesn't add the marketplaces a repository lists under `extraKnownMarketplaces`".) | Confirmed (clone; marketplaces, 2026-12-14); subagent (skills) | The prompt says to read `maintainer/refresh-practices/SKILL.md`. This plugin's hooks, the merge guard included, don't run there. |
| Merging | No page documents a merge capability or a guard against merging. | Not found | The skill never merges; the PR review is the check. |

## Rechecked 2026-12-14 (M6 PR 8)

Both pages were fetched again with `curl` (200) before setting up the task. The confirmed rows above still read the same: the `claude/` default and "a rule that access can bypass doesn't block a run's push", the proxy that "doesn't limit which branches a push can update", the GraphQL 403 with its REST fallback, the 403 for other repositories, "more often than once per hour are rejected", and subscription usage. New or newly confirmed (all *confirmed*):

| Fact | Detail | Effect |
|---|---|---|
| Hourly caps | "Scheduled runs, including one-off runs": 100 per hour per account. "None of these hourly limits has overage." | No effect at two runs a month. |
| Connectors | "All of your connected MCP connectors are included by default." (Now, 2027-01-01: "When you create a scheduled task, all of your currently connected connectors are included by default.") | The task is created with none (`hosts/claude/notes.md`). |
| Default allowlist | Lists `code.claude.com`, `anthropic.com`, `www.anthropic.com`, `github.com` and `raw.githubusercontent.com`; not `docs.github.com` or the other source hosts. | Nine hosts go in the `aips-refresh` environment. |
| Repo hooks | The repo's `.claude/settings.json` hooks load "in a session with one repository". This repo commits no such file. | No hooks in the task, the merge guard included. |
| Permission prompts | A run "begins in auto mode"; once blocks reach the repeated-block thresholds, "a permission prompt appears in the run's session and waits until someone answers it". (Now, 2027-01-01: "a permission prompt can appear in the run's session"; "A run can still stop and wait for you to answer a permission prompt", for example an action that matches an `ask` rule.) | A stalled run needs the maintainer to open it. |
| Run outcome | "These outcomes say how the session ended, not whether Claude completed the work your prompt describes." | Check the run's transcript, not only its row. (v2.1.347 fixed scheduled tasks "showing a run as completed when it had ended with a question from Claude"; noted 2026-12-15. v2.1.353 [Claude Code on the web]: "you can now also be told when a run starts but then fails (usage limits aside), usually once until a run works again"; noted 2027-01-01.) |
| GitHub connection | When it's missing or expired, "the scheduled task skips runs until you reconnect, for up to 72 hours"; after that "the task turns off". | Noted in `hosts/claude/notes.md`. |
| Environments | Added from the environment selector under the new-session message box. The API `/schedule` uses takes an existing `environment_id` and offered no way to create one (seen 2026-12-14, not from the docs). | The maintainer made `aips-refresh` by hand. |

## First run, 2026-12-15 (seen, not from the docs)

Read with RemoteTrigger `get` and `get_run_log` on the afternoon of the run.

| Seen | Detail | Effect |
|---|---|---|
| The run's row ends early | `last_run` read `SUCCEEDED` with `finished_at` 06:04:52 UTC, but the run's log goes on until 06:09: it waited for its subagents, wrote the record, pushed and opened the PR at 06:08:41. The first turn ended while subagents were still working. | Like the run outcome row: read the log or look for the PR, not only the row's time and status. |
| Network | Every fetch returned 200, including `platform.claude.com`, which isn't in the environment's nine added hosts. | That host isn't a reason the refresh skips those pages; `cited-pages.sh` not listing it is. |
| After the PR | The run went on working after the PR opened: a CI check came in as a notification, and the run checked it and reported "checks success". | The task's prompt says to stop after the PR; reacting to its own CI did no harm. |

## Plain-text forms of doc pages

Each form below was fetched with `curl` and returned 200 on 2026-12-10.

| Site | Form |
|---|---|
| Claude Code docs | `https://code.claude.com/docs/en/<page>.md`; index at `https://code.claude.com/docs/llms.txt`; changelog at `https://raw.githubusercontent.com/anthropics/claude-code/main/CHANGELOG.md` |
| GitHub docs | `https://docs.github.com/api/article/body?pathname=/en/<path>` (listed in `https://docs.github.com/llms.txt`). Appending `.md` gave a 404 on 2026-12-10; on 2026-12-14 it returns Markdown (200, `text/markdown`), though `llms.txt` doesn't mention it. |
| Codex | `https://learn.chatgpt.com/docs/<slug>.md` (index at `https://learn.chatgpt.com/docs/llms.txt`). Old `developers.openai.com/codex/` links redirect to new slugs. |
| Gemini CLI | `https://geminicli.com/docs/<path>.md`; `https://geminicli.com/llms.txt` |
| AGENTS.md spec | `https://raw.githubusercontent.com/agentsmd/agents.md/main/README.md` (`agents.md/llms.txt` is a 404) |
| EGM history | `https://github.com/google/elephant-goldfish-model/commits/main.atom` |
