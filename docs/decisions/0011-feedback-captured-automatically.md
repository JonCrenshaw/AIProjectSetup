# 0011. Process feedback is captured automatically and sent with approval

- Status: Accepted
- Date: 2026-11-29

## Context
The plugin should improve from real use, but a feedback command the user has to remember will rarely run.

## Decision
Capture is local and automatic (setup retrospective, wrap, milestone review) into `.setup/feedback.md`, tagged with pattern IDs. Sending is raised automatically by wrap and the session-start hook when a threshold is reached, and the user approves each send. The send command is never allowlisted, so the permission prompt is a second approval.

## Consequences
- Feedback flows without anyone remembering a command.
- Needs thresholds, snooze and a "never" setting to avoid nagging.
- The maintainer side needs a triage process (M4).
