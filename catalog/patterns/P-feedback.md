---
id: P-feedback
title: Process feedback capture
tier: core
summary: Friction with the process is logged locally and silently, tagged by pattern ID, and offered for sending (with preview and approval) when a threshold is reached.
skills: [start, wrap, send-feedback, retrofit]
capabilities: [Session-start event, Local-only files]
requires: []
config: [feedback.mode, feedback.threshold_entries, feedback.threshold_days, paths.feedback]
guide: docs/patterns/P-feedback.md
---

## What
`.setup/feedback.md` collects short entries about the *process* (not the project): instructions the user had to repeat, skills never used, defaults overridden, confusing steps. Each entry names a pattern ID. When enough build up, the agent offers to send them upstream; the user previews and approves every send.

## Why
The plugin should improve from real use, but a feedback command nobody remembers never runs (ADR 0011). Feedback is public, so it describes the process, never the project (ADR 0014).

## When you don't need it
Opt out at setup (`feedback.mode: never`: nothing is logged). Confidential or employer projects use `private`: entries are logged but never offered or sent.

## Implementation
- Default path `.setup/feedback.md`, committed (it's about the process).
- `feedback.mode`: `threshold` (default) · `ask-every-wrap` (wrap also offers whenever there's at least one unsent entry) · `private` (logged, never sent) · `never` (not logged).
- Threshold: `feedback.threshold_entries` (default 5) unsent entries, or `feedback.threshold_days` (default 30) since the oldest.
- Entry format:

```markdown
- YYYY-MM-DD · P-<id> · <plugin version> · <host> · friction|missing|unused|bug|outdated
  What happened (process only): ...
  Source: <public URL> · <what the page says>
  Suggestion: ...
  Sent: no
```

Types: `friction` (a step got in the way), `missing` (the process lacked something), `unused` (a pattern or skill was skipped by choice), `bug` (a skill or pattern did something wrong as written), `outdated` (it contradicts current practice or a tool's current behavior). An `outdated` entry needs its `Source` line: a public page (a tool's docs or changelog, a public spec or article) and, in a few words, what it says instead. Other types have no `Source` line (ADR 0039).

Entries from the `new-project` retrospective use `new-project.<step>` (the interview step number) in place of `P-<id>`, or `new-project` for the interview as a whole. Entries from the `retrofit` retrospective use `retrofit.<step>` (the skill's step number) or `retrofit`.

Template (log header): [`templates/feedback.md`](../templates/feedback.md).

### Counting (ADR 0029)
An unsent entry is a line that is exactly `  Sent: no` (two-space indent, nothing after it) **after the `## Entries` heading**. The format example in the log's header sits above that heading, and an entry's text can only quote the phrase inline, so neither counts. The oldest unsent entry's date is on the `- YYYY-MM-DD ·` line that opens it. `start`, `wrap` and the session-start event all use this rule.

### Offer and snooze
- `start` and the session-start event offer to send at the threshold. `wrap` offers at the threshold, or in `ask-every-wrap` mode whenever there's at least one unsent entry. Never in `private` or `never` mode, and not while snoozed. A `feedback.mode` value not listed above counts as `private`: no offer, since a wrong guess would lead to a public send.
- **"Not now"** writes `.setup/local/feedback.json` (per machine, gitignored): `{"snoozed": "YYYY-MM-DD", "unsent": <count now>}`. The snooze ends when the unsent count rises above `unsent` (a new entry), or `feedback.threshold_days` after `snoozed`.
- **"Never"** offers to set `feedback.mode: private`, with the user's yes: entries are still logged, never offered. `never` is for not logging at all.

### Sending
The `send-feedback` skill: rewrites project details into generic wording (an `outdated` entry's public source link is kept; any other URL is removed), shows the exact final text, and creates one public issue in the plugin manifest's `repository`, laid out like the `process-feedback` issue form renders, with no label. Without the PR host's tool it gives a prefilled form link (or the form link and text to paste, past 6,000 characters). Sent entries are marked in place: `  Sent: yes · <issue link> · YYYY-MM-DD`. A send deletes the snooze file.

### Triage (maintainer side)
Entries are weighed by how many senders report the same thing, except `outdated`: its source is checked instead (a page the practices refresh already reads is fetched and the claim compared; any other link is a lead the maintainer opens). A confirmed contradiction is enough for a change on one report (ADR 0039).

## With host capabilities
- **Session-start event:** raise the send offer at the threshold, covering sessions that never wrap.

## Signals to add it
Always, unless opted out.
