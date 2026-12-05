# 0032. Claude hook set: tool and config lists brought up to date

- Status: Accepted
- Date: 2026-12-05
- Partly supersedes: [0020](0020-claude-hook-set.md) (the runtime's list of commands, the config keys hooks read, and the session-start row's feedback "slot")

## Context
ADR 0020 set the rules for the Claude hooks as lists: the commands a script may use, the config keys hooks read, and what each hook does. Later work added to all three without changing those lists. The nudge ADRs (0025–0028) brought in the `context.*` keys and a file written at session start; ADR 0027 noted that write, but ADR 0029, which put the feedback offer in the session-start hook, didn't mention the lists. The M4 close's doc map pass found that 0020 still read as the hook contract, but it was out of date: three scripts use `awk`, and `cat`, `head`, `tail`, `cut`, `tr`, `dirname` and `rm` are used too, none of them on the list.

## Decision
- **Commands.** Hook scripts may use `sh` builtins plus `sed`, `grep`, `awk`, `date`, `cat`, `head`, `tail`, `cut`, `tr`, `dirname`, `mkdir`, `mv`, `rm` and `git`, all of which Git for Windows ships with Git Bash. `awk` is POSIX `awk` only (no `gawk` extensions), since macOS ships BSD `awk` and some Linux systems ship `mawk`. Only the merge guard may call `gh`. Still no jq. `rm` only removes the hook's own temp files under `.setup/local/`.
- **Config keys.** Hooks read `paths.now`, `paths.milestones`, `paths.feedback`, `wrap.merge`, `hooks.enabled`, `feedback.mode`, `feedback.threshold_entries`, `feedback.threshold_days`, `context.nudge_at`, `context.urgent_at` and `context.window`. [`catalog/config.md`](../../catalog/config.md) is the one home for each key's default and readers. This list repeats it only so that this ADR is complete.
- **Session-start row.** The feedback slot is filled. The hook prints a send-feedback offer by `P-feedback`'s rules (ADR 0029): it counts unsent entries, offers only in `threshold` and `ask-every-wrap` mode, and reads the snooze from `.setup/local/feedback.json`. It writes only `.setup/local/model.json` (ADR 0027).
- **Keeping the lists true.** A change that adds a command, a key or a file a hook writes updates this ADR's lists with a new partly-superseding ADR, or writes that ADR in the same PR. The header comment of each script stays the home for how that hook works (doc map).

## Consequences
- 0020's other rules stand: POSIX sh, quiet when not set up, `hooks.enabled`, exit codes, writing only inside `.setup/local/`, and the tests.
- `awk` adds no install requirement: it ships with every OS the README's Requirements list names. The hook tests pass with `mawk` as `awk` (Ubuntu, 2026-12-05), as well as under Git Bash and WSL (M4 PR 5).
- The rule for keeping the lists true asks for a little more care when a hook changes. The other way, lists that silently go stale, is what this ADR fixes.
