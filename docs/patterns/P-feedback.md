---
title: Process feedback capture
parent: Patterns
nav_order: 11
---

# Process feedback capture (`P-feedback`)

*Tier: core · Pattern file: [`catalog/patterns/P-feedback.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-feedback.md) · Skills: [`start`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/start/SKILL.md), [`wrap`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/wrap/SKILL.md), [`send-feedback`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/send-feedback/SKILL.md), [`retrofit`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/retrofit/SKILL.md)*

When the process gets in the way, the agent writes a short note about it in a local log, tagged with the pattern it concerns. Once enough notes build up, it offers to send them to the plugin's repository. You see the exact text and approve every send.

## What it is

A log at `.setup/feedback.md`, committed with the project. Each entry is about the *process*, never the project:

```markdown
- 2026-03-10 · P-wrap · 0.6.0 · <host> · friction
  What happened (process only): the wrap asked to update the README for a change that touched only tests.
  Suggestion: skip the README check when only test files changed.
  Sent: no
```

Entries have a type: `friction`, `missing`, `unused`, `bug`, or `outdated` when a pattern contradicts current practice or a tool's current docs. An `outdated` entry adds a line with the public page that says so:

```markdown
- 2026-12-12 · P-context · 0.6.6 · <host> · outdated
  What happened (process only): the pattern says to keep a rule in the instructions file that the tool now applies by default.
  Source: https://example.com/tool-docs/memory · the docs list this rule under "what you can stop doing"
  Suggestion: drop the rule from the instructions template.
  Sent: no
```

Entries are written during the work, mostly at the wrap: an instruction the user had to repeat, a skill nobody used, a default the user overrode, a step that confused. They're written without asking, since writing one costs nothing and changes nothing outside the project.

Sending is the step that asks. When there are enough unsent entries (5 by default, or the oldest is 30 days old), `start` or `wrap` offers to send them. `send-feedback` rewrites any project details into generic wording (an `outdated` entry's public source link stays; every other link goes), shows the final text, and posts it as one public issue only after your yes. "Not now" snoozes the offer until a new entry arrives or the time runs out.

Set `feedback.mode` in `.setup/config.yml` to choose how it behaves:

| Mode | What happens |
|---|---|
| `threshold` (default) | Logged; offered at the threshold |
| `ask-every-wrap` | Logged; every wrap offers if anything is unsent |
| `private` | Logged; never offered or sent |
| `never` | Nothing logged |

## Why

The plugin should get better from real use, and the people using it are the ones who see where it rubs. But a "send feedback" command that nobody remembers never runs, and friction noticed mid-task is forgotten by the end of it. So capture is automatic and local, and sending is raised for you ([ADR 0011](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0011-feedback-captured-automatically.md)).

Feedback ends up in a public issue, so it describes the process, never the project: no names, no paths, no business details. The rewrite and the preview are there so that nothing about the project leaves without you seeing it ([ADR 0014](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0014-feedback-describes-process.md)). Confidential or employer projects use `private`, so the log is still useful to you and nothing is ever offered.

### In a session

*Without it:* three times in a month you tell the agent "you don't need to ask before updating `now.md`". Each time it's a small annoyance, and each time you forget about it by the end of the session. The plugin's maintainers never hear about it, and the next version asks the same way.

*With it:* the second time, the wrap logs one entry against `P-capture`: "user approved a `now.md` update they consider routine; suggestion: don't ask for one-line state updates". A few weeks later `start` says five entries are waiting. You read the rewritten text, see nothing about your project in it, and approve. It arrives as one issue the maintainers can triage by pattern ID.

## When you don't need it

When you don't want it: choose `never` at setup and nothing is logged. On projects that can't send anything outside, use `private`: you keep a record of what's awkward in your own process, and nothing is offered.

## Start small

Keep a short file of process gripes: the date, which step, what happened. When it reaches a handful, read it and decide what to change in your own setup, or open an issue on the plugin's repository with the parts that aren't about your project.

## Related

- [`P-wrap`](P-wrap.md): where most entries are logged, and the send is offered.
- [`P-start`](P-start.md): offers the send at the threshold, covering sessions that never wrap.
- [`P-milestones`](P-milestones.md): the milestone close summarizes the milestone's feedback, and planning reads the unsent entries.
- [ADR 0029](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0029-feedback-send-design.md): counting, snooze and how a send works.
- [ADR 0039](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0039-outdated-feedback-type.md): the `outdated` type, and how its source is checked instead of counted.
