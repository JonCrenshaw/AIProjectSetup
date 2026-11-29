# 0006. A discovery interview instead of a fixed template

- Status: Accepted
- Date: 2026-11-29

## Context
The most valuable parts of earlier project setups were specific to each project: the one design rule that keeps it changeable, who is the authority on what, and the checks for where wrong answers would hurt. These can't be templated.

## Decision
`new-project` interviews the user and generates a setup from the pattern catalog, including drafts of those project-specific parts.

## Consequences
- Setups fit the project instead of carrying unused scaffolding.
- The interview's questions become a key part of the product and need feedback (see 0011).
