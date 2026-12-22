---
name: start
description: Start a work session on this project. Loads the current state, checks for staleness and a missed wrap, triages the notes inbox, and confirms the session goal before any edit. Use at the beginning of a session, or when the user says "start", "where were we" or "what's next". Also sets up an unattended run, reviews a finished one, and runs one loop of it when the prompt hands over a brief.
---

# Start a session

Implements [`P-start`](../../catalog/patterns/P-start.md), reading [`P-now`](../../catalog/patterns/P-now.md).

**Make no edits in this skill** except the ones the user approves in steps 4–6 (and two small files under `.setup/local/`: step 1's retrofit offer record and step 4's snooze file). Finish by confirming the goal.

## Which kind of session?

- **A loop of an unattended run:** the prompt says `unattended run:` and gives the path of a `brief.md`. Nobody can answer a question. Follow [`run-loop.md`](run-loop.md) instead of the steps below.
- **The user asks to set up an unattended run:** follow steps 1 to 3 below, then [`run-setup.md`](run-setup.md).
- **The user hands over or takes back a kind of decision for runs:** [`run-review.md`](run-review.md), "Withdrawing a delegation".
- **Anything else:** the steps below. Step 2 finds a run that is waiting for its review.

## Project facts to read

Read `.setup/config.yml` if it exists. Use these keys, or the defaults (key reference: [`catalog/config.md`](../../catalog/config.md)):

| Key | Default |
|---|---|
| `paths.now` | `docs/now.md` |
| `paths.inbox` | `notes.txt` |
| `paths.milestones`, `paths.ideas` | `docs/milestones/`, `docs/ideas/` (used only if the folder exists) |
| `paths.feedback` | `.setup/feedback.md` |
| `staleness.recap_after_days` | `14` |
| `feedback.mode` | `threshold` |
| `feedback.threshold_entries` | `5` |
| `feedback.threshold_days` | `30` |

## Steps

1. **Load state.** Read the project instructions file (it may already be loaded), `now.md`, and the active milestone doc if `now.md` links one.
   - **Remote first.** If the project has a remote, fetch it and compare the main branch with the remote's copy before reading `now.md`: work merged elsewhere (another machine, a cloud session) leaves the local copy describing an older state. Behind: say by how many commits and offer to pull (on the main branch, with a clean tree), then read `now.md` from the result. If the fetch fails (offline, no access), say so and carry on with the local copy.
   - **Not set up?** No `.setup/` folder means the project never used the plugin (the hooks stay silent there). In a folder with work in it (an instructions file, a `now.md`, docs or code; a README, licence, `.gitignore` or empty repository doesn't count), say the project isn't set up with the plugin and offer `retrofit`. In an empty or nearly empty folder, offer `new-project` instead. A yes makes it the session goal (step 6), and replaces the `now.md` offer below, since retrofit proposes one; if the user declines, carry on with what's there, including that offer.
   - **Older setup?** If `plugin_version` in `.setup/config.yml` is older than the installed plugin's version (its manifest, as the host adapter's "Install / manifest" row says), say so in one line and offer the `retrofit` skill: "set up with X, installed Y; `retrofit` lists what changed and proposes updates. Run it now?" A yes makes it the session goal (step 6); a no leaves it for the user to run later by name. The installed version is in the installed plugin's own manifest (its folder, not the project's; the host adapter's "Install / manifest" row names the file). Offer it once per installed version: skip the line if `.setup/local/retrofit.json` records this installed version as offered; otherwise write `{"offered": "<installed version>"}` there after showing it, but only if `.setup/local/` is gitignored (if it isn't, write nothing and offer it again next time). Like the feedback snooze, it's written without a further yes; gitignored, per machine.
   - No `now.md`? Say the project has no current-state file. Offer to create a minimal one (date + one next step, format in `P-now`), then go to step 6.

2. **Staleness.**
   - If `now.md` names a PR or branch as in flight, check whether it has merged (the PR host's command-line tool if available, otherwise `git log` on the main branch). If it merged and `now.md` still says it's in flight, say so and offer a checkpoint to fix `now.md`.
   - If `now.md` says a PR merged (a wrap that handed the merge to auto-merge writes it that way; ADR 0047) and it's still open, say so and why: a check failed, a check is still pending, or a review is waiting. Offer to run the wrap again from its merge step; a failed check is new work.
   - If `now.md`'s date is older than `staleness.recap_after_days`, open with a three-line recap: where things stand, what was last done, the next step.
   - **Checks left for this start.** If an in-flight or blocked item in `now.md` names something to confirm at the next session start (a file a hook should have written, a line the status should show, a fix to see live), check each one now and report what you saw, before proposing the goal.

   - **A run waiting for its review.** If a `.setup/local/runs/*/report.md` has loop entries and says `Reviewed: no`, say when the run was and how many questions and draft PRs wait, and propose its review as the goal (step 6): [`run-review.md`](run-review.md). Branches and uncommitted files the report accounts for are the run's, not a missed wrap (step 3).

3. **Missed wrap.** Compare when `now.md` was last changed (its date and its last commit) with the latest commits on the current branch and any uncommitted changes.
   - Newer work than `now.md` means the last session probably ended without a checkpoint. Say what you see (commits, changed files) and offer a **recovery checkpoint**: the `checkpoint` skill, using what git shows plus the previous session's transcript (below) if the host provides transcript access. If the user accepts, run it **after step 6**, so its next step matches the confirmed goal.
   - **Session-end record.** If `.setup/local/breadcrumb.json` exists (written by the host's session-end event, where it has one), read it: when the last session ended, on which branch, how many uncommitted files it left, and its transcript path. A record newer than `now.md`'s last change that shows uncommitted files or commits after it is a stronger sign of a missed wrap than git alone. No record: use git as above. A record older than `now.md` doesn't rule out a missed wrap: the session that did the work may still be open and so wrote no record.
   - **Reading the transcript.** Where the host has transcript access and a transcript reader (its adapter notes say which), run the reader as a fresh-context subagent when the user accepts the recovery checkpoint. Give it the project folder, when `now.md` last changed, and this session's own transcript path (from the session-start status) so it can find the earlier transcripts and skip this one; the record's transcript path is only a hint, since the last session to end may not be the one that did the work. Treat its report as proposals, since a summary can distort what it summarizes: check each item against the evidence it cites, show them, and file only what the user agrees to, through the checkpoint. Without a reader, recover from git alone.
   - **Resumed session.** If this session was resumed (the session-start status says so, or the user did), the uncommitted work may be this session's own from before the pause, which is not a missed wrap. Say what you see as work from before the pause, and offer recovery only if this session's history doesn't account for it.
   - If a session-start status was already injected into the context, use it rather than repeating the same checks.
   - Don't block on it: if the user declines, carry on.

4. **Feedback.** Skip if `feedback.mode` is `never`, `private`, or a value `P-feedback` doesn't list. Count unsent entries by [`P-feedback`](../../catalog/patterns/P-feedback.md)'s rule: lines that are exactly `  Sent: no`, after the log's `## Entries` heading (the format example above it doesn't count). The oldest unsent entry's date is on the `- YYYY-MM-DD ·` line that opens it. At the threshold (`feedback.threshold_entries` unsent entries, or the oldest at least `feedback.threshold_days` old), and unless a snooze in `.setup/local/feedback.json` is still running (`P-feedback`, "Offer and snooze"), say so in one line and offer `send-feedback`.
   - **Yes:** run `send-feedback` once the goal is confirmed (step 6), unless the user wants it first.
   - **Not now:** write the snooze file. Like step 1's retrofit offer record, it's written without a further yes; it's gitignored and per machine.
   - **Never:** offer to set `feedback.mode: private` in the config, and write it only with a yes.

5. **Inbox.** If the inbox file exists and has content, propose one home for each item, choosing from those the project has:
   - **today:** a task for this session (fold it into step 6)
   - **`now.md`:** a line under in flight, blocked or next
   - **milestone:** committed work or a design question, in the active milestone doc, or in a later milestone's row in the project's plan or roadmap (it has no doc yet)
   - **idea file:** a new file in the ideas folder, for something worth keeping but not committed to
   - **plan or design doc:** if the project has one and the item changes the design
   - **ADR:** a decision that was made (the `adr` skill)
   - **lesson:** route with the `lesson` skill
   - **leave it:** stays in the inbox for a later session
   - **drop it:** not worth doing, or no longer true
   Move nothing until the user agrees. Remove moved items from the inbox.

6. **Confirm the goal.** Propose today's goal from the next step in `now.md` (and anything from steps 2–5) and ask the user to confirm or change it. Don't edit project files until they answer.
   - If the goal is planning a milestone, or closing one, propose running the `milestone` skill for it.
   - **Before the first edit, if time has passed** since this report (the session sat idle, or another session may be working on the project): fetch again and check whether the main branch (local or remote) or `now.md` changed since start ran. If either did, say what changed and run these steps again before editing.

## Output

Keep it short:

```
Status: <branch> · now.md <N> days old | no now.md · <clean | N uncommitted files>
<recap, staleness or missed-wrap notes, if any>
<retrofit offer (not set up, or older setup), if any>
<unattended run waiting for review, if any>
<feedback line, if any>
<inbox proposals, if any>
Proposed goal: <one line>. OK?
```
