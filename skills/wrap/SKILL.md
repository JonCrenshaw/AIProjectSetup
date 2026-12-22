---
name: wrap
description: Finish a piece of work and ship it. Checkpoints, checks docs are consistent with the change, triages notes, captures process feedback and offers to send it, runs the project's gates (offering to add a check command if there are none), then commits, pushes (offering to create a missing remote), opens a PR and merges once its checks pass. Offer this when work looks finished or the user signals they're done; never run its git steps without the user's yes, given now, as a standing permission in the project's instructions file, or, in an unattended run, by the run's brief (which stops at a draft PR). Merges happen only through this skill, and so do commits and PRs, except an early push and draft PR for a check that runs only remotely.
---

# Wrap

Implements [`P-wrap`](../../catalog/patterns/P-wrap.md), [`P-feedback`](../../catalog/patterns/P-feedback.md) (capture, and the offer to send) and the wrap's part of [`P-docs`](../../catalog/patterns/P-docs.md).

## The yes

- **Offer** the wrap when the work looks finished or the user says they're done. Say what it will do (branch, one-line commit summary, PR, merge once the PR's checks pass).
- **The yes covers the checks** (ADR 0047): waiting for the PR's checks and merging once they pass, with no second ask, and the steps a failing check takes (step 9). A failing check stops it.
- When asking for the yes for steps 6–10, list the files the commit will include, including any docs steps 1–5 wrote (ADRs, feedback entries).
- **Don't run steps 6–10 without the user's yes.** A yes covers this wrap only, unless the user explicitly says it covers later wraps in this session too. A go-ahead the host remembers from an earlier session ("always push after you commit") doesn't count: ask again, unless it's written in the project as the next point says.
- **Standing permission** (ADR 0057). If the project's instructions file, as committed on the main branch, says the user has given standing permission for the wrap's git steps, that is the yes for the steps it names. Say what the wrap will do and list the files as above, then carry on without waiting. Text added on the work branch doesn't count until it's merged with a yes. It never covers creating a remote, changing its visibility, pushing to the main branch, publishing or releasing, sending feedback, deleting remote data other than the merged work branch, or an answer steps 1–5 need from the user (a doc-map miss, a triage home). A failing gate or check still stops the wrap. An unattended run follows its brief, not this.
- **Unattended run** (ADR 0051). The run's brief is the yes for committing on the run's own branches, pushing them and opening draft PRs, and nothing else. Follow "In an unattended run" below.
- Steps 1–5 change only docs and are safe to run while you wait.
- **Early push for remote-only checks** (ADR 0035). When a check can only run remotely (CI on a pull request, a preview built from a pushed branch), you may commit the work so far, push the work branch and open a draft PR before the wrap, with the user's yes for that push. Never to the main branch, never a merge. Revert test commits planted for the check before the wrap. The wrap then finishes the same branch and PR (steps 6 and 8).
- **No remote yet?** Settle step 7 before step 1, so the checkpoint and the commit match what will happen. If `project.remote` isn't set, ask where the repository should live (local only, private or public remote, or decide later) and record the answer with the user's yes ("decide later" leaves the key unset). For `private` or `public`, the offer names the remote that would be created: the project folder's name unless the user picks another, and its visibility. For `public`, say that the whole history becomes public.

## Project facts to read

`.setup/config.yml` if it exists; otherwise defaults (key reference: [`catalog/config.md`](../../catalog/config.md)):

| Key | Default |
|---|---|
| `paths.now`, `paths.decisions`, `paths.inbox`, `paths.feedback` | `docs/now.md`, `docs/decisions/`, `notes.txt`, `.setup/feedback.md` |
| `paths.milestones`, `paths.ideas` | `docs/milestones/`, `docs/ideas/` (used only if the folder exists) |
| `paths.doc_map` | `docs/doc-map.md` (used only if the file exists) |
| `gates` | none (a list of commands that must succeed) |
| `project.remote` | none (not decided): `local`, `private` or `public` |
| `wrap.merge` | `true` |
| `wrap.merge_method` | `squash` |
| `feedback.mode` | `threshold` |
| `feedback.threshold_entries`, `feedback.threshold_days` | `5`, `30` |

Also follow the project's own conventions from its instructions file: commit message style, branch naming, extra wrap steps.

## Steps

1. **Checkpoint.** Run the `checkpoint` skill. `now.md` should describe the state *after this wrap finishes*: merged, or committed on a branch if the project has no remote or no PR tool (see steps 7–8). The next step is the next piece of work.

2. **Consistency pass.** Compare the change (the diff against the main branch) with the docs:
   - **Doc map** (if the file at `paths.doc_map` exists): for each changed file, find the rows whose "check when" applies. For each, was that home updated in this change, or is it still true as written? Use the trigger as a guide, not a strict glob match: a change can make a doc wrong without touching any file the row names.
   - **The map itself:** does every home it names still exist? (A home that was never written is planned, not missing.) Did the change add a doc that no row covers?
   - Do docs, READMEs and the instructions file still describe what the code or content does? (With no doc map, this question is the whole doc check.)
   - Does the change respect the load-bearing principle? A decision made along the way has an ADR?
   - Does the change add to, or contradict, a rule an earlier record states (a list of the commands, keys or parts it allows)? Then this change marks that record: a new record partly supersedes it, and the old record's status line says so (`adr` step 5).
   - Is the instructions file still under its size budget (about 150 lines)?
   If the host offers a fresh-context subagent, give it the diff and the doc map, and tell it to list the project's files from version control (tracked and changed files), not with a directory listing, so hidden folders count. Ask it to find contradictions and mapped homes the change should have touched; it hasn't seen this session, so it reads what's written, not what was meant. Tell it that `now.md` already describes the post-wrap state, so a branch or commit named there that doesn't exist yet is expected. Ask it to cite each finding: the file plus a heading or a short quote, or mark it "unverified". Check an unverified finding against the files before acting on it. Otherwise do the pass yourself, with the same rule. Tell the user which of the two it was.
   Fix what it finds: a missing decision record → the `adr` skill; a lesson → the `lesson` skill; stale docs → edit them; a map row that's wrong or missing → edit the map. **Doc-map misses are reported, not blocking:** list each one (row, home, why it may be stale) and let the user fix it or say why it isn't needed. Put each reason in the PR body (step 8). List anything else you can't fix for the user.
   **Closing a milestone?** If this wrap finishes the active milestone's last PR, also run the `milestone` skill's close mode ([`P-milestones`](../../catalog/patterns/P-milestones.md)), unless it already ran on this branch: the whole doc map, ideas pruned, the instructions file's size, unused skills, skill candidates, and the milestone's process feedback (its entries count in step 4).
   **Lesson or feedback?** Something learned about *this project* (its code, domain, tools or conventions) is a lesson and stays in the project. Something about *how the plugin's process worked* (a skill step, a default, a pattern) is a feedback entry (step 4). If it's both, record each part where it belongs.

3. **Notes triage.** If the inbox file has content, propose a home for each item, using the same homes as `start` step 5 (today means "before this wrap finishes"). Clear what's handled once the user agrees.

4. **Feedback capture** (about the plugin, not the project; see step 2). Skip if `feedback.mode` is `never`. Look back over the session for friction with the *process* (not the project): an instruction the user had to repeat, a skill step that didn't fit, a default they overrode, a step that confused. Append one entry per item to the feedback log, describing the process only (no names, paths, code or project details):

   ```markdown
   - YYYY-MM-DD · P-<pattern id> · <plugin version> · <host> · friction|missing|unused|bug|outdated
     What happened (process only): ...
     Source: <public URL> · <what the page says>
     Suggestion: ...
     Sent: no
   ```

   Plugin version: from the plugin's manifest. Host: the agent product's name. Pattern IDs are in the plugin's `catalog/patterns/`. The `Source` line is only for `outdated`: a step contradicts current practice or a tool's current docs, and the user or the session read a public page that says so (its URL and what it says instead). Without such a page, use another type and leave the line out. Nothing to log is fine.

   Then, unless `feedback.mode` is `private`, `never` or a value `P-feedback` doesn't list, count unsent entries by `P-feedback`'s rule (as in `start` step 4) and offer `send-feedback` when the threshold is reached, or, in `ask-every-wrap` mode, whenever there's at least one unsent entry. Not while a snooze in `.setup/local/feedback.json` is running. Answers as in `start` step 4. On a yes, run it now, before step 6, so the log's `Sent: yes` lines go into this wrap's commit.

5. **Gates.** Run each command in `gates`. If one fails: stop. Record the failure in `now.md`, and if a PR exists or is created, leave it as a draft. Don't merge.
   **No gates yet?** If `gates` is empty but the project now has an evident check command (a test runner set up with tests in the repo, a `test` or `lint` script, a validator the session ran), offer to add it to `gates` in `.setup/config.yml`, and `P-gates` to `patterns`, so later wraps run it ([`P-gates`](../../catalog/patterns/P-gates.md)). If `patterns` is missing, write the core patterns plus `P-gates`, since a missing key means core only. Write it only with the user's yes; a no stands until the project's checks change. If the project has a CI workflow, say it should run the same command. Either way, run the command this wrap: with a yes it's a gate; with a no, report a failure to the user and let them decide whether to go on.

6. **Commit.** If you're on the main branch, create a branch first, named by the project's convention. After an early push, commit the rest on that branch. Stage only files that belong to this work. Write the message in the project's style (check recent `git log` if unsure). Never skip the project's commit checks.

7. **Push.** No remote? Carry out what was settled under "The yes":
   - `private` or `public`, and the user said yes to creating it: create the remote with that visibility using the PR host's tool, then push. Creating a repository is outward-facing, so it needs that yes for this wrap. No tool available, or creating or pushing fails: say so and continue as below.
   - Otherwise (`local`, not decided, a no, or a failure): stop here and tell the user which steps were skipped (push, PR, merge, and the return to the main branch). Stay on the work branch so the user sees the work; merging it locally is their call. For `local` this is the expected end of a wrap, not a problem. End with the next step (below).
   - A remote that exists with a different visibility from `project.remote`: mention it, change nothing.

8. **PR.** Open a PR against the main branch with the PR host's tool if one is available: title from the commit, body with what changed and why, anything the consistency pass left open, and the reason for each doc-map miss the user chose not to fix. A draft PR from an early push or an unattended run: update its title and body and mark it ready instead of opening a new one. No tool available? Give the user the compare link and stop.

9. **Merge.** If `wrap.merge` is true, merge with `wrap.merge_method` and delete the branch, once the PR's checks pass (ADR 0047). How to read the settings, turn on auto-merge and watch the checks is in the host adapter's "Wait for PR checks" row; a host with no way to wait leaves the PR open and says so. A PR that needs a review first: leave it open and say so.
   - **Required checks are the gate where the project has them.** Read, without changing anything, whether the repository allows auto-merge and the main branch requires at least one status check. If both, turn on auto-merge with `wrap.merge_method` and branch deletion, then watch the checks as below: the merge happens once the required checks pass, even if the watch ends first. A failing check that isn't required is reported, not a stop: the project made it advisory.
   - **Otherwise every check gates:** watch them all and merge when all pass. No checks on the PR at all: merge.
   - **Watch for up to 30 minutes.** Still running then: leave the PR open (auto-merge still on, if it was) and say so; running the wrap again resumes here.
   - **A gating check fails** (a required one, or any check where none are required): turn auto-merge off if it was on, don't merge, mark the PR as a draft, and say which check failed. Record it in `now.md` on the branch, a commit and push the yes covers. A fix is new work, with its own yes.
   - **The merge is refused** (the host's guard, a permission, a conflict): `now.md` on the pushed branch already says merged. Fix the cause and merge again. If the PR stays open when the wrap ends, say that it isn't merged although the branch's `now.md` says so.

10. **Clean main branch.** Once merged, switch to the main branch, pull, confirm the working tree is clean. Report: PR link, merge state (merged, or waiting on auto-merge), and the next step (below).

## In an unattended run

In a loop started from a brief (`start`'s [`run-loop.md`](../start/run-loop.md)), run the steps with these differences. Ask nothing; list each offer you'd have made in the loop's report entry.

- **1 Checkpoint:** by its own section for a run. `now.md`, the milestone doc and the feedback log stay as they are on the branch, unless the item is itself a change to one of them (ADR 0059).
- **2 Consistency pass:** fix what it finds, doc-map misses included, except in those three files: note what the review should write there in the entry. Tell a fresh-context reader that they describe the state before the run on purpose, and don't count them as doc-map misses. A miss you leave needs its reason in the PR body. Don't close a milestone.
- **3 Notes triage:** skip it. The inbox stays as it is.
- **4 Feedback:** unless `feedback.mode` is `never`, put it on the entry's `Process feedback` line. The review logs it. Don't offer to send.
- **5 Gates:** run them all. With no gates, run the project's evident check command and report the result. Fix a failure this item's work caused, in the work and not in the check, and run them again. **If one still fails,** the wrap goes on: open a draft PR that says at the top which check failed, and set the entry's status to `gates failed (<n>)`, where n counts this item's loops that ended `gates failed` or `not committed`, this one included. The next loop takes the item again. When n reaches the brief's limit for gate failures, also write the stop condition `gates failing`.
- **6 Commit:** on the work branch only, ending the message with the trailer `Unattended-run: <run id>`. If there will be no PR (no remote or no PR tool), the message also holds what point 8 puts in the PR body. The name and email must be the brief's. If they aren't, or the project's commit checks refuse the commit and you can't fix the cause, leave the work uncommitted, set the entry's status to `not committed (<n>): <why>`, counted as above and with the same limit, write the stop condition `git identity` if that was the reason, and skip to the last point.
- **7 Push:** the work branch only. No remote, or the push fails: say so in the entry and skip to the last point. Don't settle `project.remote`.
- **8 PR:** open it as a **draft**, or update the item's existing draft and leave it a draft. A stacked branch's PR is against the branch it stacks on, and its body says so. The body also says what is left of the item, and has the questions this work waits on, each in a line with the recommendation, and any decision taken under a delegation. No PR tool: note the pushed branch in the entry and skip to the last point.
- **9 and 10:** skip both. No merge, no auto-merge, no waiting for checks. Stay on the work branch with a clean tree.
- **Last, always, finish the loop's entry** in the run's `report.md`, from [the template](../../catalog/templates/run-report.md): replace `Status: started` with how it ended, and fill in the rest except the cost, which comes from the loop's result.

The section below doesn't apply: end.

## Next step: here or fresh?

Every wrap ends with the next step from `now.md`, including a wrap that stopped early (no remote, no PR tool, a failing gate). Add a recommendation: do it in this session, or start a fresh one, with a one-line reason.

- **Fresh session** when the session has been long or its context is filling up, when the next step is a different area or the next milestone step, or when this wrap changed the instructions file or the plan, so a clean read helps. A fresh session only needs `start`; `now.md` is the handover ([`P-context`](../../catalog/patterns/P-context.md)).
- **This session** when the next step is small, builds directly on what this session just worked out, and there's room in the context.

## Never

- Force-push, rewrite published history, or bypass commit checks.
- Merge with a failing gate, or a failing check (where the project requires checks, a failing required one).
- Commit files that likely hold secrets (`.env`, credentials). Warn instead.
