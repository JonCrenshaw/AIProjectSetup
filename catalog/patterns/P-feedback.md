---
id: P-feedback
title: Process feedback capture
tier: core
summary: Friction with the process is logged locally and silently, tagged by pattern ID, and offered for sending (with preview and approval) when a threshold is reached.
skills: [wrap]
capabilities: [Session-start event]
requires: []
config: [feedback.mode, feedback.threshold_entries, feedback.threshold_days, paths.feedback]
guide: docs/patterns/P-feedback.md
---

## What
`.setup/feedback.md` collects short entries about the *process* (not the project): instructions the user had to repeat, skills never used, defaults overridden, confusing steps. Each entry names a pattern ID. When enough build up, the agent offers to send them upstream; the user previews and approves every send.

## Why
The plugin should improve from real use, but a feedback command nobody remembers never runs (ADR 0011). Feedback is public, so it describes the process, never the project (ADR 0014).

## When you don't need it
Opt out at setup (`feedback.mode: never`). Confidential or employer projects use `private`: entries stay local and are never sent.

## Implementation
- Default path `.setup/feedback.md`, committed (it's about the process).
- `feedback.mode`: `threshold` (default) · `ask-every-wrap` · `private` · `never`.
- Threshold: `feedback.threshold_entries` (default 5) unsent entries, or `feedback.threshold_days` (default 30) since the oldest.
- Entry format:

```markdown
- YYYY-MM-DD · P-<id> · <plugin version> · <host> · friction|missing|unused|bug
  What happened (process only): ...
  Suggestion: ...
  Sent: no
```

Entries from the `new-project` retrospective use `new-project.<step>` (the interview step number) in place of `P-<id>`, or `new-project` for the interview as a whole.

Template (log header): [`templates/feedback.md`](../templates/feedback.md).

Sending is the `send-feedback` skill (M4). Until it exists, the wrap only captures.

## With host capabilities
- **Session-start event:** raise the send offer at the threshold, covering sessions that never wrap.

## Signals to add it
Always, unless opted out.
