# 0038. The nudge reads CLAUDE_CODE_DISABLE_1M_CONTEXT

- Status: Accepted; amended by 0042 (the window variable is capped and floored, so it no longer wins over the hold)
- Date: 2026-12-10
- Amends: [0027](0027-nudge-measures-against-compaction.md) (the model rule)

## Context
ADR 0027 gives models with a native 1M window a compaction point of 400000. The [model configuration](https://code.claude.com/docs/en/model-config.md) page (checked 2026-12-10, [verification note](../verification/m6-auto-compact-defaults.md)) says that with `CLAUDE_CODE_DISABLE_1M_CONTEXT=1` those models instead compact "at the 200K boundary". The nudge didn't read the variable, so with it set both flags (240k, 360k) came after compaction.

Can a hook see it? The [hooks page](https://code.claude.com/docs/en/hooks) says handlers run "with Claude Code's environment", and the [env-vars page](https://code.claude.com/docs/en/env-vars) says Claude Code "writes each env entry into the process environment". So a value set in the shell or in a settings file's `env` reaches the hook. No page says that second step for hooks in so many words, so it is *inferred*, though from two verbatim statements (read 2026-12-10). The same env-vars page says on/off variables accept `1`, `true`, `yes` or `on`.

## Decision
In ADR 0027's order (first match wins), the model step changes: when `CLAUDE_CODE_DISABLE_1M_CONTEXT` is `1`, `true`, `yes` or `on` (case-insensitive), every model gets 200000. Otherwise the model table applies as before. `context.window` and `CLAUDE_CODE_AUTO_COMPACT_WINDOW` still come first.

## Consequences
- Users who turn off 1M context get the flags before compaction again (120k and 180k).
- The docs' list of models the variable holds at 200K didn't clearly name Haiku 5.5 (a summarized read). The hook applies 200000 to every model. If Haiku 5.5 actually keeps 400K under the variable, its flags come early, which is the safe direction.
- If the hook environment ever stops carrying settings `env` values, the variable set that way is missed silently, back to 0027's behavior. The practices refresh rechecks both citations (ADR 0037).
