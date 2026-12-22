---
id: P-wrap
title: Wrap tied to shipping
tier: core
summary: Commit, PR and merge happen inside the wrap (an early draft push for a remote-only check aside), which first checkpoints, checks consistency, triages notes and runs gates; git steps need the user's yes, given at the wrap, as a standing permission in the instructions file, or by an unattended run's brief.
skills: [wrap, checkpoint]
capabilities: [Pre-command guard, Fresh-context subagent, Permission model, Wait for PR checks]
requires: [P-now, P-capture]
config: [gates, wrap.merge, wrap.merge_method, project.remote, paths.doc_map]
guide: docs/patterns/P-wrap.md
---

## What
The wrap is how work reaches the main branch: checkpoint → consistency pass → notes triage → feedback capture → gates → commit → push → PR → merge → clean main branch. The agent offers it when work looks finished or the user signals they're done.

## Why
If tidy-up depends on the user saying "wrap", it gets skipped whenever work is merged some other way. Tying it to shipping means every merge made through the agent passes the consistency pass (ADR 0009). Asking before git steps keeps outward-facing actions under the user's control.

## When you don't need it
Projects without version control: the wrap shrinks to checkpoint + consistency pass + notes triage. Projects without a remote or PR host stop after the commit; `project.remote: local` makes that the expected end.

## Implementation
- Gates are project facts: commands listed under `gates` in `.setup/config.yml` that must pass. No gates by default.
- `project.remote` (`local`, `private` or `public`; recorded at setup): with no remote yet, the wrap offers to create one with that visibility, only with the user's yes, or asks where the repository should live if it isn't set.
- `wrap.merge` (default `true`) and `wrap.merge_method` (default `squash`) control the last steps.
- The consistency pass checks the change against the doc map (`P-docs`) and reports homes that should have changed but didn't, without blocking. A wrap that closes a milestone also checks the whole map.
- A failing gate stops the wrap: leave the PR as a draft and record the failure in `now.md`.
- **The yes covers the PR's checks** (ADR 0047): the wrap waits for them and merges once they pass. Where the repository requires checks and allows auto-merge, the required checks are the gate and auto-merge carries out the yes; otherwise every check gates, watched for up to 30 minutes. A failing check stops the merge and leaves the PR as a draft.
- The wrap ends with the next step from `now.md` and a recommendation: continue in this session or start a fresh one, with a reason (see `P-context`).
- Never run git steps without a yes. A yes covers later wraps in the same session only if the user says so; a go-ahead the host remembers across sessions doesn't count.
- **Unattended run** (ADR 0051): the run's brief is a written yes for one run. It covers the run's own work branches, commits, pushes and draft PRs, and nothing else. The wrap then ends at the draft PR and completes the loop's report entry; the review session updates `now.md` when it lands the PR (ADR 0059).
- **Standing permission** (ADR 0057): a permission the user gave, written in the instructions file and committed on the main branch, is the yes for the git steps it names, in every session. The agent never suggests it, and writes it only when the user gives it in their own words, with the date. It never covers creating a remote or changing its visibility, pushing to the main branch, publishing, sending feedback, or deleting remote data other than the merged work branch, and it adds nothing to the host's allowlist. An unattended run follows its brief (`P-unattended`), not this. The user withdraws it by deleting the sentence.
- **Early push for remote-only checks** (ADR 0035). When a check can only run remotely (CI on a pull request, a preview built from a pushed branch), the agent may commit the work so far, push the work branch and open a draft PR before the wrap, with the user's yes for that push. Never to the main branch, never a merge. Test commits planted for the check are reverted before the wrap. The wrap then runs as usual and finishes the same PR.

```markdown
## Finishing: wrap
Offer to wrap when work looks finished or the user signals they're done. Never run git steps without a yes.
Commits, PRs and merges happen only as part of a wrap, except an early push of the work branch and a draft PR, with a yes, when a check runs only remotely. Merges happen only in the wrap. In an unattended run, the run's brief is the yes for its own work branches, commits, pushes and draft PRs, and for nothing else.
```

With a standing permission, this sentence replaces "Never run git steps without a yes." (keep only the steps the user named):

```markdown
The user has given standing permission to commit and merge (YYYY-MM-DD): once a wrap is under way, its commit, push of the work branch, PR and merge need no separate yes, provided the gates and checks pass. Anything else outward-facing (creating the remote, changing its visibility, publishing, deleting remote data other than the merged work branch) still needs a yes.
```

## With host capabilities
- **Pre-command guard:** block a merge command when `now.md` wasn't updated on the branch.
- **Wait for PR checks:** watch the PR's checks after the yes, so the merge happens in the same wrap.
- **Fresh-context subagent:** run the consistency pass with a reviewer that hasn't seen the session. Each finding cites the file plus a heading or a short quote, or is marked unverified and checked before acting on it.
- **Permission model:** keep push and merge off the allowlist, so the host's own check stays in place; where its mode prompts, that's a second approval (ADR 0036).

## Signals to add it
Always.
