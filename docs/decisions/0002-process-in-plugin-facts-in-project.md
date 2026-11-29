# 0002. The process lives in the plugin; project facts live in the project

- Status: Accepted
- Date: 2026-11-29

## Context
Generic skills like start and wrap need project-specific details: which checks to run before merging, where domain-specific notes go.

## Decision
Shared skills stay generic and read project-specific details from the project's own files (instructions file, `.setup/config.yml`). Truly project-specific checks (e.g. a domain correctness audit) are skills inside that project.

## Consequences
- One `wrap` serves every project without forking.
- The config file format becomes a contract that needs care when it changes.
- This is the repo's load-bearing principle: a change that bakes one project's specifics into a shared skill is wrong.
