---
name: start
description: Start a work session on this project. Loads the current state, checks for staleness and a missed wrap, triages the notes inbox, and confirms the session goal before any edit. Use at the beginning of a session, or when the user says "start", "where were we" or "what's next".
---

# Start a session

Implements [`P-start`](../../catalog/patterns/P-start.md), reading [`P-now`](../../catalog/patterns/P-now.md).

**Make no edits in this skill** except the ones the user approves in steps 4–6. Finish by confirming the goal.

## Project facts to read

Read `.setup/config.yml` if it exists. Use these keys, or the defaults (key reference: [`catalog/config.md`](../../catalog/config.md)):

| Key | Default |
|---|---|
| `paths.now` | `docs/now.md` |
| `paths.inbox` | `notes.txt` |
| `paths.feedback` | `.setup/feedback.md` |
| `staleness.recap_after_days` | `14` |
| `feedback.mode` | `threshold` |
| `feedback.threshold_entries` | `5` |
| `feedback.threshold_days` | `30` |

## Steps

1. **Load state.** Read the project instructions file (it may already be loaded), `now.md`, and the active milestone doc if `now.md` links one.
   - No `now.md`? Say the project has no current-state file. Offer to create a minimal one (date + one next step, format in `P-now`), then go to step 6.

2. **Staleness.**
   - If `now.md` names a PR or branch as in flight, check whether it has merged (the PR host's command-line tool if available, otherwise `git log` on the main branch). If it merged and `now.md` still says it's in flight, say so and offer a checkpoint to fix `now.md`.
   - If `now.md`'s date is older than `staleness.recap_after_days`, open with a three-line recap: where things stand, what was last done, the next step.

3. **Missed wrap.** Compare when `now.md` was last changed (its date and its last commit) with the latest commits on the current branch and any uncommitted changes.
   - Newer work than `now.md` means the last session probably ended without a checkpoint. Say what you see (commits, changed files) and offer a **recovery checkpoint**: the `checkpoint` skill, using what git shows plus the previous session's transcript if the host provides transcript access. If the user accepts, run it **after step 6**, so its next step matches the confirmed goal.
   - Don't block on it: if the user declines, carry on.

4. **Feedback.** Unless `feedback.mode` is `never` or `private`, count entries in the feedback log marked `Sent: no`. At the threshold (`feedback.threshold_entries` unsent entries, or the oldest unsent one at least `feedback.threshold_days` old), say so in one line and offer to send (or, if no send skill is installed yet, mention the count only). "Not now" is fine.

5. **Inbox.** If the inbox file exists and has content, propose a home for each item: an ADR, a lesson (route with the `lesson` skill), a line in `now.md`, a task for today, leave it in the inbox for later, or delete. Move nothing until the user agrees.

6. **Confirm the goal.** Propose today's goal from the next step in `now.md` (and anything from steps 2–5) and ask the user to confirm or change it. Don't edit project files until they answer.

## Output

Keep it short:

```
Status: <branch> · now.md <N> days old · <clean | N uncommitted files>
<recap, staleness or missed-wrap notes, if any>
<feedback line, if any>
<inbox proposals, if any>
Proposed goal: <one line>. OK?
```
