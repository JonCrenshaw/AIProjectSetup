# 0027. The nudge measures context against where compaction starts

- Status: Accepted
- Date: 2026-12-03
- Partly supersedes: [0026](0026-context-nudge-from-transcript.md) (the window: `context.window`, else 200000 raised to 1000000)
- Amended by: [0038](0038-nudge-reads-disable-1m-context.md) (the model step: 200000 for every model under `CLAUDE_CODE_DISABLE_1M_CONTEXT`)

## Context
Right after 0.4.0, the nudge told the maintainer context was "63% full" in a 1M-token session at about 126k tokens: with `context.window` unset, ADR 0026 divides by 200k. Setting `context.window: 1000000` would be worse. Per the [model configuration docs](https://code.claude.com/docs/en/model-config.md), Claude Code compacts models with a native 1M window (Fable, Sonnet 5 and later, Haiku 5.5, Opus 4.7 and later) near 400k by default (about 367k tokens), and 200k models at 200k. So against 1M, the 60% and 90% flags (600k, 900k) would come after compaction, and the nudge exists to come before it. The status line's `used_percentage` is already measured against the auto-compact window, not the full window ([status line docs](https://code.claude.com/docs/en/statusline.md)).

What a hook can read (docs checked 2026-12-03): the `SessionStart` input has an optional `model` field (a plain ID, missing after `/clear` for example). `UserPromptSubmit`, where the nudge runs, gets no model. No hook input gives the window size or compaction point. `CLAUDE_CODE_AUTO_COMPACT_WINDOW` sets the compaction window when the user sets it; `/autocompact` and the `autoCompactWindow` setting set it in ways a hook can't read without going outside the project.

Maintainer's choice, 2026-12-03: make it dynamic now, as 0.4.1.

## Decision
- **100% means where compaction starts**, not the full window. The flags read "N% of the way to automatic compaction".
- **Where compaction starts, first match wins:** `context.window` (a manual override, kept for compatibility); else `CLAUDE_CODE_AUTO_COMPACT_WINDOW` (digits, or with a `K`/`M` suffix); else the session's model: 400000 for the families with a native 1M window, 200000 for other known Claude models; else 200000. Past the figure in use (the user raised the compaction point some other way), it's raised to 1000000.
- **`SessionStart` records the model** in `.setup/local/model.json` when its input has one. The nudge uses the last model recorded, from any session: after `/clear` the input has none, and the model rarely changes between sessions.
- The status line record, where one runs, still wins over all of this; its percentage already uses the compaction point.

## Consequences
- In the maintainer's sessions (Opus 5.5, default compaction) the flags come at about 240k and 360k, before compaction near 367k, with no configuration.
- A table of model families lives in `context-nudge.sh` and needs a line when a new family changes the default. An unknown model gets 200000, which is early but safe. A model switched mid-session isn't seen until the next session start.
- `session-start.sh` now writes one file. ADR 0020's "writes nothing" for it no longer holds; it stays inside `.setup/local/`.
- The 90% flag on a 200k model comes at 180k, close to compaction at 200k; the thresholds stay configurable.
