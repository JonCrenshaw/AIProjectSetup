# 0047. Retrofit offers a choice for overlapping steps; the wrap waits for checks and merges once they pass

- Status: Accepted; amended by [0048](0048-retrofit-fixes-from-live-checks.md) (the replaced section's pointer; a kept command's format move; set-aside work also sets `now.md`'s active-branch line)
- Date: 2026-12-18
- Amends: [0044](0044-retrofit-design.md) (the "Never" list; the clean-start rule), [0045](0045-retrofit-baseline-and-found-answers.md) (the baseline leaves settings files to step 4), [0046](0046-retrofit-host-settings-and-auto-update.md) (a missing settings file on the upgrade path), [0009](0009-wrap-tied-to-shipping.md) (what the wrap's yes covers), [0043](0043-main-ruleset.md) (the ruleset gains a required check)

## Context
M6 PR 12 ran `retrofit` 0.8.0 in two earlier projects ([record](../verification/m6-retrofit.md)). Both retrofits merged, and six findings came out of the runs:
1. A project's own start, wrap, ADR and milestone commands were kept by default. The maintainer wanted to see how each differs from the plugin's and choose.
2. The wrap left the PR open while CI ran ("if the PR needs … checks first, leave it open and say so"). In both runs the maintainer wanted one yes to cover waiting and merging.
3. The clean-start rule had no way through work in flight. Stashing, a branch from main, a wrap, then restoring worked, but the skill didn't describe it.
4. The upgrade path left out a missing settings file even with `P-permissions` on.
5. Outward-facing allow rules: the user may want them, but the agent won't write them, and which file they belong in wasn't said up front.
6. Gates that drift from CI weren't caught after setup.

**How to wait for checks** was researched from the docs on 2026-12-18:
- GitHub auto-merge "merges a pull request automatically after all required reviews and status checks pass". It needs the repository setting "Allow auto-merge", and only people with write access can turn it on ([automatically merging a pull request](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/automatically-merging-a-pull-request)). It waits for *required* checks only. A project that requires none (this repo's ruleset until now, and anything the plugin sets up) gets no wait.
- `gh pr checks --watch --fail-fast` waits until the checks finish, exits on the first failure, and exits 8 while checks are pending ([gh pr checks](https://cli.github.com/manual/gh_pr_checks)).
- Claude Code: a foreground command has a 10-minute ceiling. Background commands run with no time limit locally, but the docs don't say the agent is woken when one exits. The Monitor tool is documented for "Poll a PR or CI job and report when its status changes", with a 30-minute limit per watch. The desktop app's "Merge when ready" turns on GitHub's auto-merge. In a `/ship` or `/steward` watch, Claude Code blocks commands that turn on auto-merge when Claude acts without a message from the user ([tools reference](https://code.claude.com/docs/en/tools-reference), [desktop](https://code.claude.com/docs/en/desktop), [ship](https://code.claude.com/docs/en/ship-command)).

**"No auto-merge"** appears in plan §16 and ADRs 0030 and 0037 as a mitigation: nothing reaches `main` without the maintainer's yes, above all PRs an agent drafted from untrusted input (web pages, issues). No record rules out GitHub's feature as such. Turning it on after the wrap's yes carries out that yes later; it doesn't replace it.

**Why checks are left unrequired:** advisory checks (coverage, previews), checks that depend on outside services, checks that don't run on every PR (a path filter, a skip condition; requiring one blocks those PRs forever), and, most often, nobody set it up, since required checks must be named one by one and the default is none. This repo was the last case: one CI job, `checks`, that runs on every PR, offline, and has passed on the last 15 merged PRs.

## Decision
**Retrofit** (maintainer, 2026-12-15, from the runs):
1. **Overlapping process steps.** For each of the project's own commands, skills or instruction-file sections that does the job of a plugin skill, `retrofit` shows how the two differ in substance and offers, with no default: the plugin's (theirs moved with `git mv` to `.setup/archive/<its path>`, a folder no host loads from (maintainer, 2026-12-18); a section of the instructions file gets a one-line pointer at its top instead), keep theirs (`AGENTS.md`'s matching section points to it), or pieces of the plugin's the user names, added to theirs in full. It runs on both paths. The "Never" list allows exactly these additions and the archive move.
2. **A missing settings file** is offered on the upgrade path too, when `P-permissions` is on.
3. **Work in flight:** set aside (stash with a yes, retrofit on a branch from the main branch, `now.md` records how to restore it after the merge), committed first by the user, or included knowingly. No default.
4. **Gates against CI:** step 4 (now "Host settings and gates", which also runs when the project is up to date) compares `gates` with CI's commands and proposes each difference. CI itself is never changed.
5. **Outward-facing allow rules:** step 4 says up front that the skill never writes them, and that a user who wants one adds it to their personal settings file.

**Wrap** (maintainer, 2026-12-18):

6. **The yes covers waiting and merging.** The wrap's yes for its git steps covers waiting for the PR's checks and merging once they pass. The offer says so. A failing check stops it.
7. **Required checks are the gate where a project has them.** After opening the PR, the wrap reads (read-only) whether the repository allows auto-merge and the base branch requires at least one status check.
   - **Both:** it turns on auto-merge with the merge method and branch deletion. Then it watches the checks as below, so a failure is reported in the session and the wrap can end on a clean main branch. If the watch ends first, auto-merge still merges once the required checks pass. A failing non-required check is reported but doesn't stop the merge: the project chose to make it advisory.
   - **Otherwise:** every check gates. It watches them for up to 30 minutes and merges when all pass.
   - **A failing gating check** (a required one, or any check where none are required): turn auto-merge off if it was on, don't merge, mark the PR as a draft, report which check failed. A fix is new work with its own yes.
   - **Still running after 30 minutes**, with no auto-merge: leave the PR open and say so. Running the wrap again resumes from the merge step.
   - A required review still leaves the PR open, as before.
8. **How to watch is host-specific** and lives in the adapter notes (a new contract capability, "Wait for PR checks"). For Claude Code: `gh pr checks <PR> --watch --fail-fast` in the foreground with the tool's longest timeout, run again while it exits 8 (pending), up to 30 minutes in all. It relies only on documented behavior (the shell tool's foreground timeout and the GitHub CLI's exit codes) and on nothing the CLI and the desktop app do differently, as far as the docs say; not yet seen live. Monitor is the alternative where a foreground wait doesn't fit. Research record: [`verification/m6-wait-for-checks.md`](../verification/m6-wait-for-checks.md).
9. **`start` checks the hand-off.** `now.md` already describes the state after the wrap, so it says the PR merged. If `start` finds that PR still open, it says why: a check failed or is still pending.
10. **Setup and retrofit raise required checks.** For a project on a PR host with CI, `new-project`'s report and `retrofit`'s gates check say whether the CI job that runs the gates is required. If it isn't, they say why it matters for the wrap and the trap (a job that doesn't run on every PR must not be required). A repository setting is the user's to change; the plugin never changes one.

**This repository:** the `main` ruleset (id 29517799) gains a required status check, `checks` (GitHub Actions), not strict (a branch needn't be up to date). "Allow auto-merge" is on. Both changed by the agent with the maintainer's yes, 2026-12-18. Plan §16's "no auto-merge" becomes "nothing merges without the maintainer's yes; the wrap may hand that yes to auto-merge".

## Consequences
- One yes now takes a PR all the way to merged, without the user returning to the session. The yes still comes first, so plan §16's control holds.
- With "Allow auto-merge" on, anything with write access could turn on auto-merge for its own PR, the scheduled refresh included (it acts as the maintainer). Its skill's "Never" list forbids merges, and its PRs are drafts, which can't be merged until someone marks them ready. The ruleset's required check doesn't stop that; review of the draft does.
- A red CI can no longer be merged into this repository by anyone.
- A wrap on a project without required checks now holds the session for up to 30 minutes. That's the price of not merging untested work.
- The ruleset is a repository setting, recorded here and in ADR 0043's status line.
- `retrofit` may now edit a project's own command or section, but only with additions the user named, each shown in full and approved on its own.
