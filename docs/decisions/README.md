# Decision records (ADRs)

One file per non-trivial decision: `NNNN-short-slug.md`, numbered in order, counting records on unmerged branches. **Append-only:** to change a decision, write a new ADR that supersedes the old one and update the old one's status line. Never rewrite history.

## Format

```
# NNNN. Title

- Status: Accepted | Superseded by NNNN | Proposed | Rejected
- Date: YYYY-MM-DD

## Context
What problem or question led to this.

## Decision
What we chose.

## Consequences
What this makes easier, harder, or requires.
```

Keep them short. The reasoning is the valuable part.
