---
id: P-gates
title: Local gates mirrored in CI
tier: recommended
summary: The checks that must pass before a merge are listed once as project facts, run locally by the wrap and again in CI.
skills: [wrap]
capabilities: [Permission model]
requires: [P-wrap]
config: [gates]
guide: docs/patterns/P-gates.md
---

## What
Gates are the commands that must pass before work merges: tests, lint, type checks, a build. They're listed under `gates` in `.setup/config.yml`, the wrap runs them before committing, and CI runs the same commands on the PR.

## Why
If the agent only learns about a failure from CI, it finds out after the session has moved on. If CI only runs what the agent runs locally, nothing catches a skipped step. Listing the commands once and running them in both places means a green wrap predicts a green CI, and a red CI points at a real gap rather than a different set of checks.

## When you don't need it
Non-code projects, or code projects with no automated checks yet. `gates` defaults to none and the wrap skips the step, offering to add a check once one appears. Without CI, the local half still works on its own.

## Implementation
- `gates`: a list of shell commands, run from the project root, in order. The first failure stops the wrap: the PR stays a draft and the failure goes in `now.md`. In an unattended run the work still reaches a draft PR that names the failure, and the next loop takes the item again (ADR 0058).
- When `gates` is empty and a check command appears (tests, a lint script, a validator), the wrap offers to add it, so the pattern can start later than setup.
- Keep gates fast enough to run every wrap. Slow suites belong in CI only, and are named as CI-only in the instructions file.
- CI runs the same commands. When a gate is added or changed, change the CI workflow in the same PR.
- No CI template in M2: the CI workflow depends on the forge, not the AI tool.

```yaml
# .setup/config.yml
gates:
  - npm test
  - npm run lint
```

```markdown
## Gates
The commands under `gates` in `.setup/config.yml` must pass before a merge. The wrap runs them; CI runs the same list. Change both together.
```

## With host capabilities
- **Permission model:** put the gate commands on the allowlist so the wrap runs them without a prompt each time (see `P-permissions`).
- Fallback: the user approves each gate run.

## Signals to add it
- The project is code and has at least one test, lint or build command.
- A merge broke something a command would have caught.
- CI failed on something the session could have checked.
