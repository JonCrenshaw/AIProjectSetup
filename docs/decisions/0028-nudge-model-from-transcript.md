# 0028. The nudge takes the model from the transcript first

- Status: Accepted
- Date: 2026-12-03
- Partly supersedes: [0027](0027-nudge-measures-against-compaction.md) (where the model comes from)

## Context
ADR 0027 finds where compaction starts from the session's model, which `session-start.sh` records from the `SessionStart` input's optional `model` field. A capture of that input in the desktop app on 2026-12-03 showed no `model` at all (only `session_id`, `transcript_path`, `cwd`, `scratchpad_dir`, `hook_event_name`, `source`). So no record is written there, and the nudge fell back to 200k: in an Opus 5.5 session it would flag at about 120k, the bug 0.4.1 meant to fix.

The nudge already reads the transcript's last assistant message for its token counts. That same line names the model the API answered with (`"model":"claude-opus-5-5"`), and it's this session's model, not the last one any session recorded.

## Decision
- **The model, first match wins:** the `model` on the transcript line the token counts come from; else the one `session-start.sh` recorded in `.setup/local/model.json`; else 200000 as before. The order of the other sources (`context.window`, then `CLAUDE_CODE_AUTO_COMPACT_WINDOW`, then the model) is unchanged.
- **Synthetic messages are skipped** (`"model":"<synthetic>"`, written without an API call): they have no real usage or model, so the last real assistant message is used instead.
- `session-start.sh` keeps recording the model where its input has one (the CLI may send it; not yet checked), as the fallback for a transcript line without one.

## Consequences
- In the desktop app the 1M fix now applies: checked on a live Opus 5.5 transcript, about 130k tokens read as 32%, not 64%.
- A model switched mid-session is seen at the next prompt, not the next session start (an improvement on 0027).
- The nudge depends a little more on the transcript format: if the `model` field moves or changes shape, it falls back to the record, then 200k, which is early but safe.
