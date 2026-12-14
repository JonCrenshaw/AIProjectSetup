# M6 verification: auto-compact defaults the context nudge relies on

*Checked 2026-12-10 with `curl` against the page's Markdown twin. The baseline for the next practices refresh (ADR 0037, point 3): if the page stops saying any "Confirmed" line below, the files under "Depends on it" need a look.*

Source: [model configuration](https://code.claude.com/docs/en/model-config.md), sections "Default auto-compact thresholds", "Compaction near 400K on a 1M model" and "Sessions that run past 400K by default".

**Depends on it:** `compact_for` in [`context-nudge.sh`](../../hosts/claude/hooks/context-nudge.sh) (the model table), [ADR 0027](../decisions/0027-nudge-measures-against-compaction.md), and the idea [`nudge-reads-autocompact-setting`](../ideas/nudge-reads-autocompact-setting.md).

| Fact | Detail | How sure | Effect on the nudge |
|---|---|---|---|
| Which models have a native 1M window | "the Fable models, Sonnet 5 and later, Haiku 5.5, and Opus 4.7 and later". | Confirmed | Matches `compact_for`'s 400k patterns. A new family needs a line there. |
| The `auto` window on those models | "`auto` is 400K, so your session compacts near 400K tokens". | Confirmed | 100% for the nudge is 400000 on these models. |
| Where compaction actually runs | "On `auto` at 400K, compaction runs at about 367K tokens." With `/autocompact 1M`, "about 967K". | Confirmed | The 90% flag (360k) comes just before compaction at about 367k. |
| Older and 200K models | Sonnet 4.6 and Opus 4.6 without extended context "compact at the 200K boundary"; so do native 1M models under `CLAUDE_CODE_DISABLE_1M_CONTEXT=1`. | Confirmed | 200000 for other known models is right. With that variable set (`1`, `true`, `yes` or `on`), `compact_for` gives every model 200000 ([ADR 0038](../decisions/0038-nudge-reads-disable-1m-context.md), 0.6.5). |
| Sessions that run past 400K | A larger window for: more than about 180K tokens of system prompt, tools and instruction files ("Raised for that conversation"); a resumed conversation already past 400K ("1M until the conversation compacts"); Desktop and cloud scheduled tasks and self-hosted environments ("1M"); versions before v2.1.334 ("1M"). | Confirmed | The flags come early, never late. Recorded in the idea. |
| Unrecognized model IDs | Compact "at the context window Claude Code assumes for the ID" (a gateway alias, for example). | Confirmed | The nudge gives an unknown model 200000: early, safe. |
| Cloud sessions | "can compact before these thresholds". | Confirmed | The nudge doesn't run there (no plugin hooks in a cloud task, ADR 0037). |
| Ways to set the window | `/autocompact` (saved per model in `modelSettings`), `autoCompactWindow`, `--autocompact`, and `CLAUDE_CODE_AUTO_COMPACT_WINDOW`, which "takes precedence over the command, the flag, and the `autoCompactWindow` setting". | Confirmed | Only the variable is visible to a hook (ADR 0027); the others are the idea's subject. |

Every figure `context-nudge.sh` hard-codes still matches the page. The one gap found, `CLAUDE_CODE_DISABLE_1M_CONTEXT`, is handled since 0.6.5 (ADR 0038). A hook sees the variable, including one set in a settings file's `env`: the [hooks page](https://code.claude.com/docs/en/hooks) says handlers run "with Claude Code's environment", and the [env-vars page](https://code.claude.com/docs/en/env-vars) says each `env` entry is written "into the process environment" (both read 2026-12-10; that `env` values reach hooks is inferred from the two).

**Re-read 2026-12-14** ([practices review 2026-12-14](practices-review-2026-12-14.md)). Every figure still matches. Three new facts on the pages:
- With 1M context turned off, "Setting the auto-compact window above 200K doesn't lift the hold, because Claude Code caps that window at the model's context window" ([model configuration](https://code.claude.com/docs/en/model-config.md)). `context-nudge.sh` reads the window variable first, so with both set it measures against the larger window (finding 2; a script fix, not made here).
- `CLAUDE_CODE_DISABLE_1M_CONTEXT` "holds models that run with the 1M window by default to a 200K window" ([environment variables](https://code.claude.com/docs/en/env-vars.md)), Haiku 5.5 included. That settles ADR 0038's open point: the hook's 200000 for every model is right.
- Idle compaction: "On the one-hour cache, a session past about 200K tokens that sits idle is compacted shortly before the cache expires" ([best practices](https://code.claude.com/docs/en/best-practices.md)). Whether it fires `PreCompact` isn't stated (an open question in `hosts/claude/notes.md`).
