# 0025. Two-level context nudge, and the status line with `P-context`

- Status: Partly superseded by 0026 (the nudge also reads the transcript where no status line runs)
- Date: 2026-12-02
- Partly supersedes: [0020](0020-claude-hook-set.md) (the `UserPromptSubmit` row: "once per `session_id`, past the threshold") and [0024](0024-permissions-keys-and-settings-templates.md) (the status line offered only with `P-permissions`)

## Context
M3 PR 8 adds the context nudge planned in ADR 0020: a `UserPromptSubmit` hook that reads the context used % the status line records, and suggests "checkpoint and continue fresh". Two things changed while planning it:

- **One nudge isn't enough.** A single nudge at 60% is easy to wave off at the start of a step, and nothing speaks up again when the window is nearly full and compaction is close. Once per session also goes silent for good after a compaction, although usage climbs again. (Maintainer's choice, 2026-12-02: two flags, 60% and 90%.)
- **The status line came only with `P-permissions`.** ADR 0024 put the status line question inside the `P-permissions` interview step, so a project with that pattern off got no status line and the nudge had nothing to read. Context usage is a capability of `P-context`, which is core.

Docs (verification row 7 and "Status line input and timing"): `UserPromptSubmit` stdout on exit 0 reaches Claude as context but makes no transcript entry; the status line input carries `session_id` and `context_window.used_percentage` (input tokens only, `null` early on and right after `/compact`), and a run can be cancelled midway.

## Decision
- **Two flags**, read from new config keys: `context.nudge_at` (default `60`) and `context.urgent_at` (default `90`), whole numbers 1–100, or `off`. An unreadable value turns that flag off rather than failing.
  - At `nudge_at`: finish the current step, then offer to checkpoint and continue in a fresh session.
  - At `urgent_at`: tell the user before more work and offer to checkpoint now, since compaction may come soon.
- **Each flag speaks once per climb.** The hook keeps the level reached (0, 1 or 2) per `session_id` in `.setup/local/nudge.json` and speaks only when the level goes up. When usage falls (after compaction), the stored level falls with it, so a later climb nudges again. Jumping straight past `urgent_at` gives only the urgent message.
- **The status line records** `{"session_id", "used_percentage"}` in `.setup/local/context.json`. It does this only in a set-up project (`.setup/` next to `.claude/`), only when the value changed, and atomically. It finds the project root from its own path, not from `git` or the undocumented working directory. A `null` % keeps the last record. The hook ignores a record from another session.
- **The nudge goes to Claude, not straight to the user.** Its text tells Claude to tell the user. Showing it to the user directly (a `systemMessage` field) wasn't confirmed in the docs; revisit in PR 9 if the live run shows Claude dropping it.
- **The status line belongs to `P-context`.** `new-project` offers it whenever a host adapter has a status line template, whether or not `P-permissions` is on. Without `P-permissions`, the adapter writes a settings file holding only the status line. Still no config key for the status line itself: the file being there is the record.

## Consequences
- Two new config keys; existing projects get the defaults, and the nudge only works where the status line script from this PR is installed (none yet outside this repo's tests).
- The nudge depends on the status line actually running. If a host surface doesn't run it (to be seen in the desktop app in PR 9), the hook stays silent, which is safe.
- Thresholds count input tokens only, as `used_percentage` does. The auto-compaction point isn't documented, so 90% is a judgment call; the key lets a project move it.
- The user doesn't see the nudge text itself, only what Claude says about it.
