# 0052. Unattended runs: permissions worked out before the run, and a settings file per run

- Status: Accepted
- Date: 2026-12-19
- Partly supersedes: [0036](0036-permissions-follow-host-mode.md) (no deny rules: the run's own settings file has them)

## Context
A headless loop has no one to approve a prompt. From the docs (checked 2026-12-19; permission modes read whole from its `.md` source: [permission modes](https://code.claude.com/docs/en/permission-modes), [permissions](https://code.claude.com/docs/en/permissions), [settings](https://code.claude.com/docs/en/settings), [CLI reference](https://code.claude.com/docs/en/cli-reference)):
- `claude -p` starts in `default` mode, where a call that needs approval is denied; with `--permission-mode auto` the classifier decides instead. A run doesn't stall: a blocked call is denied and the loop goes on, and with `denyInsteadOfPrompting` the turn ends after 20 blocked calls in a row. So the cost of a missing permission is a loop that quietly can't run its tests or build, not a hang.
- Auto mode allows installing dependencies declared in the project's manifests and lock files, read-only requests and local file work, and blocks force pushes, merging unapproved PRs and downloading and running code. Running tests and builds isn't named either way. An allow rule skips the classifier, except for writes to protected paths and a few other cases; broad rules such as `Bash(*)` are dropped in auto mode, narrow ones like `Bash(npm test)` stay.
- **Auto mode allows pushing to any branch of the working repository, the default branch included**, and opening a PR that matches the request. Only a deny rule or the remote's branch protection stops a push to `main`.
- The classifier reads boundaries stated in the conversation ("don't push") as a block, and an approval stated there can clear a block. Both are re-read from the transcript, so compaction can lose them; the docs say to use a deny rule to keep one.
- Rules are checked deny, then ask, then allow; a deny at any level can't be allowed elsewhere, and deny rules hold in every mode, `bypassPermissions` included.
- `--settings` (a file or inline JSON) sits above the user, project and local files and below managed settings; permission lists from all of them are combined.
- A Bash rule matches the command text, so it "isn't a security boundary": `Bash(git push *)` doesn't stop `git -C . push`. Real enforcement is the sandbox or a pre-command hook.

PR 1's trial (finding 3; maintainer, 2026-12-19) asked that a run's needed commands be worked out before it starts.

## Decision
1. **Before the run, in the setup session ([0050](0050-unattended-run-lifecycle.md)),** the agent works out which commands the brief's items will need: the gates, the project's test runner and build tool, package installs, any binaries an item names. It proposes an allow rule for each, one exact rule per command where it can. Never for outward-facing commands (push, merge, release, publish, issues, messages) or commits.
2. **Where the allow rules go, by the maintainer's choice for each:** the run's own settings file (the default: only this run gets them, and the project's settings stay as they are), or the project's allowlist through `permissions.allow` (also useful interactively; written only with the maintainer's yes, as `P-permissions` already says).
3. **The run's settings file** is generated per run from the brief, passed with `--settings`, and never shipped. It holds the run's allow rules, `denyInsteadOfPrompting`, and deny rules for what the brief rules out ([0051](0051-unattended-authority.md)'s "never" list): `gh pr merge` while merging is off, pushes to the main branch, force pushes, creating a remote, releases. This is the one place the plugin writes deny rules (0036 still holds for project settings: a deny there would block an interactive yes).
4. **The loops run in auto mode** (`--permission-mode auto`), so anything not allowed or denied goes to the classifier rather than being refused outright.
5. **The guard is layered, and none of it is a boundary alone:** auto mode's own blocks, the run's deny rules, the existing merge hook, and the brief. The sandbox is recommended where the host has it, not required (milestone: not on native Windows).

## Consequences
- A loop that can't run what it needs is caught before the run, not found in the morning; what the classifier still denied shows in the loop's result for the review session.
- The project's settings change only with a yes, and only for commands the maintainer wants allowed interactively too.
- The brief's wording reaches the classifier: a brief must not state approvals beyond [0051](0051-unattended-authority.md)'s scope, and its limits are backed by deny rules, not left to the conversation (the brief template says so).
- Deny rules catch the run's mistakes, not a determined workaround; the morning report lists every push the run made so the review can check them.
- PR 4's driver builds the settings file from the brief and passes it; PR 3's setup step proposes the allow rules. Auto mode needs a supported model and a recent CLI, which the driver's version check covers.
