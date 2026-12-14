# 0041. The merge guard fails open when it can't run

- Status: Accepted
- Date: 2026-12-14
- Amends: [0020](0020-claude-hook-set.md) (the merge guard)

## Context
The merge guard (`merge-guard.sh`) is a shell-form `PreToolUse` command hook: `sh "…"`. On Windows without Git Bash, `sh` can't start. The [hooks page](https://code.claude.com/docs/en/hooks.md) (checked 2026-12-14) says that on most events a failed hook lets the action go ahead, but "On Windows without Git Bash, a shell-form `PreToolUse` … command hook that fails with `onFailure` unset can instead block the action". So every `gh pr merge`, the wrap's own included, was blocked there. The practices review found it ([finding 1](../verification/practices-review-2026-12-14.md)); the maintainer marked it "Applied as proposed" on 2026-12-14.

`onFailure` (v2.1.295 or later) takes `"continue"` or `"block"`. It decides what a *failure* does: the hook can't start, exits with a code other than 0 or 2, times out or prints invalid output. Exit 2 is a verdict, not a failure, so it still blocks.

Options considered:
- **`"continue"`: fail open** (chosen). A guard that can't run lets the merge through, the same as on every other platform and event. The wrap's yes is the check that always holds; the guard is a backstop.
- **`"block"`: fail closed.** It keeps the current Windows behavior and makes it the rule everywhere: a missing `sh`, a crash or a slow `gh pr view` blocks every merge, with no way past it except removing the hook.
- **Leave it unset and say so.** It keeps a block that the user can't fix short of installing Git Bash.

## Decision
Both merge-guard entries in `hosts/claude/hooks/hooks.json` set `"onFailure": "continue"`. The script is unchanged: exit 2 blocks with its reason, exit 0 allows.

## Consequences
- Windows users without Git Bash can merge in the wrap again. The guard doesn't run for them; the README and tutorial say so.
- A broken guard on any platform now shows a `hook failed` notice and lets the merge go ahead instead of blocking it.
- On Claude Code older than v2.1.295 the field has no effect. The practices refresh rechecks the version and the Windows note (ADR 0037).
- A test checks that both entries carry the field.
