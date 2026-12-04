# 0026. Context nudge reads the transcript where no status line runs

- Status: Partly superseded by 0027 (100% is where compaction starts, found from the model)
- Date: 2026-12-03
- Partly supersedes: [0025](0025-two-level-context-nudge.md) (the nudge reads only the status line's record)

## Context
The M3 end-to-end run ([`verification/m3-end-to-end.md`](../verification/m3-end-to-end.md)) showed that the Claude desktop app never runs the project's status line: nothing was shown, and no `.setup/local/context.json` appeared in three new sessions, while the same command worked when run by hand. The docs don't say whether the desktop app runs status lines. So the nudge from ADR 0025 stayed silent on the maintainer's main host.

The `UserPromptSubmit` input has `transcript_path`, and each assistant message in the transcript carries `usage` with `input_tokens`, `cache_creation_input_tokens` and `cache_read_input_tokens`. Their sum is the context the last request used. The transcript doesn't say how big the window is: the message model ID has no `[1m]` marker even in a 1M-token session, and no environment variable names it.

Maintainer's choice, 2026-12-03: read the transcript. The option as offered took the window from a `[1m]` model ID; with no such marker, it comes from a config key instead.

## Decision
- **The status line record stays the first source.** If `.setup/local/context.json` holds a figure for this session, the hook uses it, as before.
- **Otherwise the hook reads the transcript.** It takes the last `usage` block in the transcript's final ~2 MB (lines can be 100 KB+) and adds the three input token counts.
- **The window comes from `context.window`** (tokens). Unset or unreadable: 200000, raised to 1000000 once usage passes 200000, since a 200k window can't hold more.
- **The hook creates `.setup/local/`** when it needs to store its level, since without a status line nothing else has made it.

## Consequences
- The nudge works in the desktop app with no setup beyond the plugin. The status line stays worth installing where it runs (CLI, IDE), for the user's own view.
- In a 1M-token session without `context.window`, the hook reads usage against 200k until usage passes 200k, so the 60% flag can come early (at 120k, 12% of the real window). Projects using 1M windows should set `context.window: 1000000`. A wrong window only moves when the nudge speaks, and each flag speaks once per climb.
- The hook now reads the transcript format, which isn't a documented interface. If the format changes, the hook goes silent rather than failing, which is safe.
- One more config key.
