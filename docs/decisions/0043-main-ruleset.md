# 0043. A ruleset on `main` with no bypass: changes arrive through a pull request

- Status: Accepted; extended by [0047](0047-retrofit-fixes-and-wrap-waits-for-checks.md) (the ruleset requires the `checks` CI job; auto-merge is allowed)
- Date: 2026-12-14
- Settles: [0037](0037-practices-refresh-design.md), point 6 (the `main` ruleset left for M6 PR 8)

## Context
The scheduled practices refresh (ADR 0037) runs unattended as the maintainer and pushes to `claude/refresh-YYYY-MM-DD`. That prefix is only a default. The [scheduled tasks](https://code.claude.com/docs/en/routines.md) page (rechecked 2026-12-14) says a prompt can direct a push to another branch, and "a rule that access can bypass doesn't block a run's push". Before this decision `main` had no rulesets and no branch protection. So the only guards against a run pushing to `main` were the skill's "Never" list and the maintainer's review.

GitHub's [available rules](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets) page (checked 2026-12-14) says only users with bypass permissions get past a rule, and that requiring a pull request needs no approval: "The pull request doesn't necessarily have to be approved, but it must be opened." [About rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/about-rulesets) says bypass goes only to the roles, teams or apps the ruleset lists.

Options considered:
- **PR rule, deletions and force pushes, no bypass** (chosen). It blocks a direct push to `main` from anyone, the task included. A solo maintainer's merges keep working, since every wrap already goes through a PR.
- **PR rule only.** It covers the task's risk, but leaves deleting `main` or force-pushing over its history open to any session acting as the maintainer.
- **No ruleset.** It relies on the skill and the review alone, which ADR 0037 allowed. It's weaker exactly where a web page could steer an unattended run.
- **Required reviews (plan §16).** That is a different question, deferred until there are outside contributors, because a solo maintainer can't approve their own PR.

## Decision
The repository has one ruleset, "main: changes through a pull request" (id 29517799). It targets the default branch, is active, and has an empty bypass list. Its rules are restrict deletions, block force pushes, and require a pull request with 0 approvals. Merge, squash and rebase are all allowed, and the pull request's optional review settings are off.

## Consequences
- A push to `main` fails for everyone, the maintainer and the scheduled task included. Work reaches `main` only by merging a PR, which the wrap already does.
- Its effect on a merge is seen at the next wrap (M6 PR 8's own). A direct push isn't tested on purpose.
- Renaming or changing the default branch needs the ruleset turned off first, because force pushes are blocked without bypass (the available-rules page's note).
- The ruleset is a repository setting, not a file in the repo. It is recorded here and in `hosts/claude/notes.md`'s scheduled-refresh section. The plan §16 row for branch protection now names it.
- This applies to this repository only. What user projects get for unattended runs is M8's question (`P-unattended`).
