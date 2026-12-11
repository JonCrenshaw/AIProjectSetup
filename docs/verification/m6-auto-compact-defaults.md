# M6 verification: auto-compact defaults the context nudge relies on

*Checked 2026-12-10 with `curl` against the page's Markdown twin. The baseline for the next practices refresh (ADR 0037, point 3): if the page stops saying any "Confirmed" line below, the files under "Depends on it" need a look.*

Source: [model configuration](https://code.claude.com/docs/en/model-config.md), sections "Default auto-compact thresholds", "Compaction near 400K on a 1M model" and "Sessions that run past 400K by default".

**Depends on it:** `compact_for` in [`context-nudge.sh`](../../hosts/claude/hooks/context-nudge.sh) (the model table), [ADR 0027](../decisions/0027-nudge-measures-against-compaction.md), and the idea [`nudge-reads-autocompact-setting`](../ideas/nudge-reads-autocompact-setting.md).

| Fact | Detail | How sure | Effect on the nudge |
|---|---|---|---|
| Which models have a native 1M window | "the Fable models, Sonnet 5 and later, Haiku 5.5, and Opus 4.7 and later". | Confirmed | Matches `compact_for`'s 400k patterns. A new family needs a line there. |
| The `auto` window on those models | "`auto` is 400K, so your session compacts near 400K tokens". | Confirmed | 100% for the nudge is 400000 on these models. |
| Where compaction actually runs | "On `auto` at 400K, compaction runs at about 367K tokens." With `/autocompact 1M`, "about 967K". | Confirmed | The 90% flag (360k) comes just before compaction at about 367k. |
| Older and 200K models | Sonnet 4.6 and Opus 4.6 without extended context "compact at the 200K boundary"; so do native 1M models under `CLAUDE_CODE_DISABLE_1M_CONTEXT=1`. | Confirmed | 200000 for other known models is right. **Gap:** with that variable set on a 1M model, the nudge still assumes 400k, so both flags (240k, 360k) come after compaction at 200k. Not handled yet. |
| Sessions that run past 400K | A larger window for: more than about 180K tokens of system prompt, tools and instruction files ("Raised for that conversation"); a resumed conversation already past 400K ("1M until the conversation compacts"); Desktop and cloud scheduled tasks and self-hosted environments ("1M"); versions before v2.1.334 ("1M"). | Confirmed | The flags come early, never late. Recorded in the idea. |
| Unrecognized model IDs | Compact "at the context window Claude Code assumes for the ID" (a gateway alias, for example). | Confirmed | The nudge gives an unknown model 200000: early, safe. |
| Cloud sessions | "can compact before these thresholds". | Confirmed | The nudge doesn't run there (no plugin hooks in a cloud task, ADR 0037). |
| Ways to set the window | `/autocompact` (saved per model in `modelSettings`), `autoCompactWindow`, `--autocompact`, and `CLAUDE_CODE_AUTO_COMPACT_WINDOW`, which "takes precedence over the command, the flag, and the `autoCompactWindow` setting". | Confirmed | Only the variable is visible to a hook (ADR 0027); the others are the idea's subject. |

Every figure `context-nudge.sh` hard-codes still matches the page. The one gap is `CLAUDE_CODE_DISABLE_1M_CONTEXT`, which the defaults table states and the nudge doesn't read.
