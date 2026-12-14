# 0042. The nudge reads CLAUDE_CODE_AUTO_COMPACT_WINDOW as Claude Code does

- Status: Accepted
- Date: 2026-12-14
- Amends: [0038](0038-nudge-reads-disable-1m-context.md) (the order of the window variable and the 1M hold)

## Context
ADR 0038 kept `CLAUDE_CODE_AUTO_COMPACT_WINDOW` ahead of `CLAUDE_CODE_DISABLE_1M_CONTEXT`: with both set, the nudge measured against the variable's value. The [model configuration](https://code.claude.com/docs/en/model-config.md) page (checked 2026-12-14) says otherwise: with the hold on, "Setting the auto-compact window above 200K doesn't lift the hold, because Claude Code caps that window at the model's context window". So with `500k` and the hold, compaction comes at 200K and both flags came after it. The practices review found it ([finding 2](../verification/practices-review-2026-12-14.md)).

The page also says, for every model, "Whichever way you set the window, Claude Code caps it at the model's context window." So a 200K model with `500k` compacts at 200K too. Which models are 200K: the [context windows](https://platform.claude.com/docs/en/build-with-claude/context-windows.md) page (checked 2026-12-14) lists the 1M models (Fable, Mythos, Opus 4.6 and later, Sonnet 4.6 and later, Haiku 5.5) and says "Other Claude models have a 200k-token context window." In Claude Code, Opus 4.6 and Sonnet 4.6 reach 1M only through a `[1m]` variant, and the transcript's model ID may not carry the suffix, so the hook can't tell whether one runs at 1M.

The same page's warnings table says a value that "reads as <N> tokens" below the minimum is treated "as the 100k minimum", and a value that "isn't a usable size" is ignored. It doesn't say which values those are.

## Decision
When the nudge takes its window from `CLAUDE_CODE_AUTO_COMPACT_WINDOW`:
- 0 is ignored (the next step, by model, applies). That 0 is "not a usable size" is *inferred*.
- A value from 1 to 99999 reads as 100000.
- A value above 200000 reads as 200000 when the model's whole window is 200K: with `CLAUDE_CODE_DISABLE_1M_CONTEXT` on, every model; otherwise a recognized Claude model outside the 1M list (Opus, Sonnet and Haiku 4.5 and earlier, Claude 3) whose ID has no `[1m]`.
- No cap for Opus 4.6 and Sonnet 4.6 (they may run at 1M), or for a model the hook doesn't recognize or can't find. Capping a 1M model by mistake would be worse than not capping: past 200K the nudge reads the window as raised (1M), so its flags would come after compaction.

`context.window` still comes first and is taken as written: it is the project's own statement of where compaction starts.

## Consequences
- With the hold and a large window variable, the flags come before compaction again (120k and 180k).
- The same holds for a 200K model with a large window variable.
- A small window variable no longer makes the nudge read every session as past compaction and switch to 1M.
- Opus 4.6 or Sonnet 4.6 without `[1m]` and a window variable above 200K still gets late flags; so does a 200K model the hook doesn't recognize. The model list is rechecked at each practices refresh (ADR 0037).
