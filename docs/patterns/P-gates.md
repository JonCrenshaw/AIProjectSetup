---
title: Local gates mirrored in CI
parent: Patterns
nav_order: 16
---

# Local gates mirrored in CI (`P-gates`)

*Tier: recommended · Pattern file: [`catalog/patterns/P-gates.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-gates.md) · Skill: [`wrap`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/wrap/SKILL.md)*

The checks that must pass before work merges are listed once, in the project's config. The wrap runs them before committing, and CI runs the same commands on the pull request.

## What it is

Gates are commands: tests, lint, type checks, a build, a validator. They're listed under `gates` in `.setup/config.yml`, run from the project root in order:

```yaml
gates:
  - npm test
  - npm run lint
```

The wrap runs them after the docs check and before the commit. The first failure stops the wrap: the work stays a draft, and the failure goes in `now.md` for the next session. CI runs the same list on every pull request. When a gate is added or changed, the CI workflow changes in the same PR.

A project can start with none. `gates` defaults to empty and the wrap skips the step. When a check command appears later (the first test, a lint script), the wrap offers to add it.

Gates should be fast enough to run at every wrap. A slow suite belongs in CI only, and the instructions file says so.

## Why

An agent that learns about a failure only from CI finds out after the session has moved on, often after the context that would make the fix quick is gone. CI that runs different checks from the local ones has the opposite problem: a skipped step goes unnoticed, or a red build turns out to be a check nobody runs locally. Listing the commands once and running them in both places means a passing wrap predicts a passing CI. When CI does fail, it points at a real difference (another platform, a clean checkout) and not at a different set of checks.

Gates also give the agent something it can't talk its way around. "I believe this works" is a claim. A test run is evidence, and the wrap won't commit if a gate fails.

### In a session

*Without it:* the agent finishes a change, says the tests pass (it ran one file of them), and merges. CI runs the full suite and the lint step, which fail on a type error two files away. The next session starts by working out what broke and why.

*With it:* the wrap runs `npm test` and `npm run lint` from the config before committing. Lint fails on the type error. The agent fixes it in the same session, runs the gates again, and commits. CI runs the same two commands and passes.

## When you don't need it

Non-code projects, and code projects with no automated checks yet; the wrap offers to add one when it appears. Without CI, the local half still works on its own.

## Start small

Pick the one command that would have caught your last broken merge. Run it before every commit, by hand or by asking the agent. When you set up CI, have it run exactly that command, and add commands to both places at once.

## Related

- [`P-wrap`](P-wrap.md): runs the gates before committing.
- [`P-permissions`](P-permissions.md): puts the gate commands on the allowlist so they run without a prompt.
- [`P-now`](P-now.md): where a gate failure is recorded for the next session.
