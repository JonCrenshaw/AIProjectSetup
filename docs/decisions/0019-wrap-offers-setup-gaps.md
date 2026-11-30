# 0019. `wrap` offers to fill setup gaps: the remote and the gates

- Status: Accepted
- Date: 2026-11-30

## Context
The first real `start` → `wrap` on a generated project (`docs/verification/m2-end-to-end.md`) hit two gaps that setup couldn't close:
- **No remote.** The interview never asked where the repository would live, so the first wrap stopped at "no remote" as a surprise. The user then had to create the repository by hand before the PR and merge could happen.
- **Empty gates.** Gates were off at setup because no check command existed yet. By the first wrap the project had tests and a validator, but nothing put them in `gates`, so later wraps wouldn't require them.

## Decision
- A new setup-record key, `project.remote` (`local` · `private` · `public`; unset means not decided), is asked in interview step 1. It's additive, and an unset key keeps the old behavior apart from one question (below).
- `wrap`, with no remote, settles this before its checkpoint, so `now.md` and the commit match the outcome; step 7 carries it out. For `private` or `public` it offers to create the remote with that visibility through the PR host's tool. That is outward-facing, so it needs the user's yes for that wrap, with the name and visibility shown first. If the key is unset, the wrap asks where the repository should live and records the answer with a yes. For `local` it stops after the commit as the expected end.
- `wrap` step 5: when `gates` is empty and the project has an evident check command, the wrap offers to add it to `gates` (and `P-gates` to `patterns`). It writes the config only with a yes, and runs the command that wrap either way.

## Consequences
- Existing projects see at most two new questions at a wrap, each answered once and recorded in their config.
- Creating a repository stays behind the user's yes, and nothing about it goes into shipped allowlists (`AGENTS.md`, public-repo rules).
- `P-gates` can start after setup, when the first check command appears, rather than only at the interview.
