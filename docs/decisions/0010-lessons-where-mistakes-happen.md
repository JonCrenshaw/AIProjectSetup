# 0010. Lessons go where the next mistake would happen

- Status: Accepted
- Date: 2026-11-29

## Context
A passive lessons file (`gotchas.md`) collected too much and was rarely read at the moment it would have helped.

## Decision
Lessons must clear a bar (cost real time or caused a bug, likely to recur, not already obvious) and are routed in order: enforce it (test / lint / CI / hook), edit the relevant skill, put it in the code area it concerns, note a skill candidate, add to project instructions, or drop / park it. The agent proposes the destination; it never writes silently.

## Consequences
- Lessons show up exactly when relevant.
- No single place to browse all lessons; acceptable.
