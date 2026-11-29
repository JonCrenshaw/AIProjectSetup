# 0014. Feedback describes the process, never the project

- Status: Accepted
- Date: 2026-11-29

## Context
Feedback issues are public, and feedback is drafted from inside a user's project, where it could pick up names, code or confidential details.

## Decision
`send-feedback` applies a redaction checklist and describes patterns generically; the user previews every send. Confidential or employer projects default to a private mode that saves feedback locally and never creates an issue.

## Consequences
- Less detail in feedback; pattern IDs and types carry most of the signal.
- The interview must ask whether the project is confidential.
