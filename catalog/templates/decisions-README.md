# Decision records (ADRs)

One file per non-trivial decision: `NNNN-short-slug.md`, numbered in order, counting records on unmerged branches. **Append-only:** to change a decision, write a new record that supersedes the old one and update the old one's status line. Never rewrite history.

Needs a record: anything that changes behavior users rely on, a new dependency or service, a change to the load-bearing principle, anything you'd have to explain twice.

## Format

```markdown
# NNNN. <Title>

- Status: Accepted | Proposed | Rejected | Superseded by NNNN
- Date: YYYY-MM-DD

## Context
<The problem or question, and the options considered.>

## Decision
<What was chosen.>

## Consequences
<What this makes easier, harder, or requires.>
```

Keep them short. The reasoning is the valuable part. A stub (context and decision) written mid-work is fine; the wrap fills in the consequences.
