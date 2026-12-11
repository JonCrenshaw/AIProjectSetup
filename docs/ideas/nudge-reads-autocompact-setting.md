# The context nudge reads the user's own auto-compact setting

*Parked: 2026-12-07 (a question about Claude Code's new 400K auto-compact default). Not committed to.*

**Idea:** Where no status line runs (the desktop app), the Claude context nudge finds where compaction starts from `context.window`, then `CLAUDE_CODE_AUTO_COMPACT_WINDOW`, then the model (ADR 0027, 0028). It can't see the other ways a user sets the window: `/autocompact` (saved per model), the `autoCompactWindow` setting or the `--autocompact` flag ([model configuration](https://code.claude.com/docs/en/model-config.md), checked 2026-12-07). The nudge could read `autoCompactWindow` from the project's own settings files. A value stored outside the project would stay out of reach, since hooks touch nothing outside the project and `.setup/`.

**Why it might matter:** A user who opts a 1M model out of `auto` (`/autocompact 1m`, about 967K) gets the 60% and 90% flags at about 240K and 360K, when they're really about a quarter and a third of the way. That's early and noisy but not harmful. Once usage passes 400K, the nudge switches to measuring against 1M. Claude Code's one-time "Autocompact now defaults to 400k tokens" prompt lets users choose per model, which makes this case more likely.

**Worth doing when:** someone reports early flags after changing their auto-compact window, or the M6 upstream-changes check finds that the setting has moved somewhere the hook can read.

**Related ([practices review 2026-12-09](../verification/practices-review-2026-12-09.md)):** two more ways the nudge can measure against the wrong window.
- **A model switched mid-session** isn't seen (ADR 0027). Claude Code has a `PostModelSwitch` hook event (since v2.1.251) that receives `from_model` and `to_model`; a hook could update `.setup/local/model.json` when it fires.
- **The 400K default has exceptions** ([model configuration](https://code.claude.com/docs/en/model-config.md), checked 2026-12-09): a resumed conversation already past 400K, more than about 180K tokens of system prompt, tools and instruction files, scheduled tasks (desktop and cloud), and Claude Code versions before v2.1.334 keep a larger window. The flags then fire early, never late.
