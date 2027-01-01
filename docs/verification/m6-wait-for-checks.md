# M6 PR 12.5: how the wrap can wait for a PR's checks

*Researched 2026-12-18 from the docs, by two subagents (summaries kept) and local `gh` 2.92.0 help. Seen live in PR 13's wrap: the last section. Used by [ADR 0047](../decisions/0047-retrofit-fixes-and-wrap-waits-for-checks.md) and the "Wait for PR checks" row in [`hosts/claude/notes.md`](../../hosts/claude/notes.md).*

## GitHub and the GitHub CLI

| Fact | Source | Confidence |
|---|---|---|
| `gh pr checks --watch` waits "until they finish"; `--fail-fast` exits "on first check failure"; `-i` sets the interval (default 10 s). | [gh pr checks](https://cli.github.com/manual/gh_pr_checks) | Confirmed |
| Exit code 8 means checks pending. The manual gives no separate code for a failed check or for no checks; `gh help exit-codes` says any failure is 1. | Same page; local `gh help exit-codes` | Confirmed (no separate code) |
| `gh pr merge --auto`: "If required checks have not yet passed, auto-merge will be enabled"; otherwise it merges. `--disable-auto` turns it off. | Local `gh help pr merge`; [gh pr merge](https://cli.github.com/manual/gh_pr_merge) | Confirmed |
| Auto-merge "merges a pull request automatically after all required reviews and status checks pass". It must be enabled for the repository ("Allow auto-merge"), and only people with write access can turn it on. Re-read 2027-01-01: "The **Allow auto-merge** setting doesn't apply to branches that require a merge queue." | [Automatically merging a pull request](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/automatically-merging-a-pull-request), [managing auto-merge](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-auto-merge-for-pull-requests-in-your-repository) | Confirmed |
| Whether auto-merge waits for checks that aren't required: not on the pages. The pages name only required checks. | Same pages | Not documented |
| Required checks from rulesets: `GET repos/{owner}/{repo}/rules/branches/<branch>`; from classic protection: `.../branches/<branch>/protection/required_status_checks` (404 "Branch not protected" when none). | Run against this repository, 2026-12-18 | Seen |

## Claude Code

| Fact | Source | Confidence |
|---|---|---|
| A foreground shell command has a 2-minute default timeout and a 10-minute ceiling by default. | [Tools reference](https://code.claude.com/docs/en/tools-reference), Bash | Confirmed |
| Background commands have no time limit in local, desktop and VS Code sessions (30 minutes in `-p`, SDK, CI and cloud). Whether the agent is woken when one exits: not documented. | Same page, "Background commands" | Confirmed; wake-up not documented |
| The Monitor tool is for "Poll a PR or CI job and report when its status changes"; each watch has a deadline, 5 minutes by default and at most 30. | Same page, "Monitor tool" | Confirmed |
| The desktop app shows a PR's CI status; "Merge when ready" turns on GitHub's auto-merge (repository setting needed; off in SSH and WSL sessions). Re-read 2027-01-01: "In SSH and WSL sessions: you can turn on **Merge when ready** for pull requests on github.com that list your account as the author"; Desktop "requests a squash merge unless the repository disallows squash merging or the base branch uses a merge queue". PR monitoring needs `gh` installed and signed in. | [Desktop](https://code.claude.com/docs/en/desktop), "Monitor pull request status" | Confirmed |
| `/ship` and `/steward` watch a PR and fix failing checks, but don't merge: "merge it yourself". In a watch, Claude Code blocks commands that merge, approve, turn on auto-merge or force-push when Claude acts without a message from the user. | [Ship](https://code.claude.com/docs/en/ship-command) | Confirmed |

## What this settled

- Auto-merge alone doesn't wait where no check is required, so the wrap uses it only where the main branch requires a check (ADR 0047, point 7).
- The watch runs in the foreground, since only a foreground command's end is documented to return to the agent. A run of `gh pr checks --watch` longer than the tool's timeout is run again while it reports pending, up to 30 minutes.
- Seen live in PR 13's wrap (below): the wrap waited and merged once the required check passed, and `gh pr checks` right after `gh pr create` already listed the check.

## Seen live: PR 13's wrap (2026-12-18, UTC)

The first wrap to wait for checks: M6 PR 13 ([#83](https://github.com/JonCrenshaw/AIProjectSetup/pull/83)), with the ruleset on `main` requiring `checks` and "Allow auto-merge" on. Recorded in M8 planning from the maintainer's notes.

| What | Seen |
|---|---|
| Settings read | `allow_auto_merge` true; the ruleset requires `checks`. `gh repo view --json autoMergeAllowed` isn't a valid field; the adapter's `gh api … --jq .allow_auto_merge` is right. |
| Checks right after `gh pr create` | The PR opened at 22:36:0x. `gh pr checks` right after already showed `checks` pending, not "no checks". One run, so the adapter's retry-once stays. |
| Auto-merge | `gh pr merge --auto --squash --delete-branch` at about 22:36:10: the PR stayed open with auto-merge on. |
| The wait | `checks` passed in 15 s. GitHub merged at 22:36:40; the watch (`gh pr checks --watch --fail-fast -i 15`) returned at 22:36:48. |
| Branch deletion | **The remote branch was not deleted.** With auto-merge, `--delete-branch` didn't delete it, and the repository's "Automatically delete head branches" (`delete_branch_on_merge`) is off. Deleted by hand. The wrap's step 9 and the adapter row don't say how the branch gets deleted under auto-merge: planned in M8's close (PR 8). |

This closes PR 12.5's last done-when: the wrap waited for the required check and the merge happened once it passed.
