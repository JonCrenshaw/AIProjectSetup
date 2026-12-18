# M6 PR 12.5: how the wrap can wait for a PR's checks

*Researched 2026-12-18 from the docs, by two subagents (summaries kept) and local `gh` 2.92.0 help. Nothing here was seen live yet: the first wrap run with 0.9.0 checks it. Used by [ADR 0047](../decisions/0047-retrofit-fixes-and-wrap-waits-for-checks.md) and the "Wait for PR checks" row in [`hosts/claude/notes.md`](../../hosts/claude/notes.md).*

## GitHub and the GitHub CLI

| Fact | Source | Confidence |
|---|---|---|
| `gh pr checks --watch` waits "until they finish"; `--fail-fast` exits "on first check failure"; `-i` sets the interval (default 10 s). | [gh pr checks](https://cli.github.com/manual/gh_pr_checks) | Confirmed |
| Exit code 8 means checks pending. The manual gives no separate code for a failed check or for no checks; `gh help exit-codes` says any failure is 1. | Same page; local `gh help exit-codes` | Confirmed (no separate code) |
| `gh pr merge --auto`: "If required checks have not yet passed, auto-merge will be enabled"; otherwise it merges. `--disable-auto` turns it off. | Local `gh help pr merge`; [gh pr merge](https://cli.github.com/manual/gh_pr_merge) | Confirmed |
| Auto-merge "merges a pull request automatically after all required reviews and status checks pass". It must be enabled for the repository ("Allow auto-merge"), and only people with write access can turn it on. | [Automatically merging a pull request](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/automatically-merging-a-pull-request), [managing auto-merge](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-auto-merge-for-pull-requests-in-your-repository) | Confirmed |
| Whether auto-merge waits for checks that aren't required: not on the pages. The pages name only required checks. | Same pages | Not documented |
| Required checks from rulesets: `GET repos/{owner}/{repo}/rules/branches/<branch>`; from classic protection: `.../branches/<branch>/protection/required_status_checks` (404 "Branch not protected" when none). | Run against this repository, 2026-12-18 | Seen |

## Claude Code

| Fact | Source | Confidence |
|---|---|---|
| A foreground shell command has a 2-minute default timeout and a 10-minute ceiling by default. | [Tools reference](https://code.claude.com/docs/en/tools-reference), Bash | Confirmed |
| Background commands have no time limit in local, desktop and VS Code sessions (30 minutes in `-p`, SDK, CI and cloud). Whether the agent is woken when one exits: not documented. | Same page, "Background commands" | Confirmed; wake-up not documented |
| The Monitor tool is for "Poll a PR or CI job and report when its status changes"; each watch has a deadline, 5 minutes by default and at most 30. | Same page, "Monitor tool" | Confirmed |
| The desktop app shows a PR's CI status; "Merge when ready" turns on GitHub's auto-merge (repository setting needed; off in SSH and WSL sessions). PR monitoring needs `gh` installed and signed in. | [Desktop](https://code.claude.com/docs/en/desktop), "Monitor pull request status" | Confirmed |
| `/ship` and `/steward` watch a PR and fix failing checks, but don't merge: "merge it yourself". In a watch, Claude Code blocks commands that merge, approve, turn on auto-merge or force-push when Claude acts without a message from the user. | [Ship](https://code.claude.com/docs/en/ship-command) | Confirmed |

## What this settled

- Auto-merge alone doesn't wait where no check is required, so the wrap uses it only where the main branch requires a check (ADR 0047, point 7).
- The watch runs in the foreground, since only a foreground command's end is documented to return to the agent. A run of `gh pr checks --watch` longer than the tool's timeout is run again while it reports pending, up to 30 minutes.
- To see live: the wrap waiting and merging on a PR whose checks are still running (PR 12.5's done-when), and whether `gh pr checks` right after `gh pr create` reports no checks before CI registers.
