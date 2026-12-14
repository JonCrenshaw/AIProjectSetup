---
name: milestone
description: Plan the next milestone or close the current one, from steps rather than from memory. Plan mode reviews the whole remaining roadmap, the parked ideas and unsent process feedback, then writes the milestone doc with the review in its first log line. Close mode checks the whole doc map, prunes ideas, checks the instructions file's size, looks for unused skills and skill candidates, and summarizes the milestone's process feedback into its last log line. Use when the user asks to plan or start a milestone, when now.md's next step is planning one, or (close) in the wrap of a milestone's last PR. No git steps.
---

# Milestone

Implements [`P-milestones`](../../catalog/patterns/P-milestones.md) (planning review and close), with the milestone parts of [`P-ideas`](../../catalog/patterns/P-ideas.md), [`P-docs`](../../catalog/patterns/P-docs.md), [`P-feedback`](../../catalog/patterns/P-feedback.md) and [`P-instructions`](../../catalog/patterns/P-instructions.md).

Two modes: **plan** and **close**. Ask which if the request doesn't say. **No git:** this skill writes docs only; the wrap commits them. Propose every change (to the roadmap, an idea, a skill, the doc map, the instructions file) and make it only with the user's yes; the log lines that record what was decided need no further yes.

## Project facts to read

`.setup/config.yml` if it exists; otherwise defaults (key reference: [`catalog/config.md`](../../catalog/config.md)):

| Key | Default |
|---|---|
| `paths.now`, `paths.milestones` | `docs/now.md`, `docs/milestones/` |
| `paths.ideas` | `docs/ideas/` (used only if the folder exists) |
| `paths.doc_map` | `docs/doc-map.md` (used only if the file exists) |
| `paths.feedback`, `feedback.mode` | `.setup/feedback.md`, `threshold` |

**The roadmap** (the plan or roadmap file that holds later milestones as rows): the doc map's row for design or roadmap names it. No map, or no such row: ask the user where later milestones are listed, and offer to add a row.

## Plan mode

1. **Read.** The whole roadmap, not only the next row; every file in the ideas folder; the last closed milestone doc (its last log line says what the close left for planning); `now.md`.
   - **Unsent feedback** (skip in `feedback.mode: never`): entries in the feedback log after `## Entries` whose `Sent:` line is `no` and whose ID is `P-milestones` or `P-ideas`, skipping any an earlier planning log already applied. They describe what went wrong in earlier planning, so apply them now rather than waiting for a plugin release. Say which you applied; leave them unsent, since the plugin still needs them.

2. **Review with the user.** Go through each question; the user decides every item.
   - **This milestone's row:** is each committed item and design question still wanted here?
   - **Later rows:** does anything belong in this milestone now, or need to come first? Has the last milestone made a later row wrong, mis-ordered or redundant?
   - **Orphans:** every committed item sits in exactly one milestone, and every design question with the work it blocks. Look wherever the roadmap lists future work, not only at milestone rows: tables of things still to build, open questions, risks whose mitigation is still to be built, and doc map homes still unwritten that the last close kept. Each orphan gets a milestone (committed: someone has asked for it or the work needs it) or becomes an idea (worth keeping, not committed to). Where it was listed, point to its new home.
   - **Ideas:** for each idea file, commit it (or part of it) to this or a later milestone, keep it, or drop it. An idea untouched over several milestones is a candidate to drop.

3. **Write the doc** from the project's milestone template (or the plugin's [`templates/milestone.md`](../../catalog/templates/milestone.md)) at `<paths.milestones>m<N>-<slug>.md`:
   - PRs sized to finish, wrap included, in one session. For each done-when, say whether it can be seen on the branch; if only after the merge, say where its result is recorded.
   - **The close gets its own PR**, last, after the PR that proves the milestone's done-when. Small items left over from earlier PRs go in an earlier PR or in the close, never in the done-when PR: a last PR holding the run, the close and the leftovers rarely fits one session.
   - The first log entry records the review: `<date>: doc written. Planning review: …`, with what was looked at, each orphan found and where it went, each idea's outcome, and the feedback entries applied (sub-bullets per question are fine). A reader should see that every row and every idea was considered.

4. **Apply what was decided**, with the user's yes:
   - Roadmap rows changed, added or moved.
   - Committed ideas: delete the file (links to it become plain text naming where it went). Part committed: trim the file to what's left and note where the rest went.
   - `now.md`: link the doc on its milestone line, and set the next step to the doc's first PR (with the `checkpoint` skill, or by hand in `P-now`'s format).

5. **Fresh read.** If the host offers a fresh-context subagent, give it the new doc and the roadmap and ask what's missing, unclear or too big for one session. Otherwise ask the user to read the doc before work starts.

## Close mode

Runs in the wrap of the milestone's last PR (wrap step 2), or on its own before that wrap. Read the milestone doc's log first: earlier PRs may have left notes for the close.

1. **Doc map:** one pass over the whole map, not only the rows this milestone touched. Is each home still true? Are any docs dead? Is a planned home that's still unwritten still wanted? If the host offers a fresh-context subagent, give it the map and the milestone's diff, ask it to cite each finding (the file plus a heading or a short quote, or "unverified"), and check each finding against the files before acting on it.

2. **Ideas:** prune the ideas folder. Drop what's no longer true; flag ideas untouched over several milestones.

3. **Instructions file size:** count its lines against its budget (about 150, or the one it states). Over budget: propose what moves out (checklists into skills, explanations to their doc map homes) and what goes. If the host adapter names an instructions audit, suggest running it too.

4. **Unused skills:** list the skills the project can use: the ones the host lists as available (the plugin's included) and any the project keeps itself. For each, did it run this milestone? Use the milestone log and, if the host has transcript access, the milestone's transcripts; otherwise ask the user. Not run because its trigger never came up is fine. If the log and the user disagree, ask. Skipped by choice: for the project's own skill, propose removing or changing it; for a plugin skill, a feedback entry (`unused`, step 6).

5. **Skill candidates:** multi-step work done from memory more than once this milestone (the same sequence in two or more log lines, sessions or transcripts, or a checklist kept in `now.md` or the instructions file). For each: about this project → propose a project skill (or a script, if the steps are mechanical), or an idea if it isn't clear yet; about the plugin's process → a feedback entry (`missing`, step 6).

6. **Process feedback** (skip in `feedback.mode: never`): look back over the whole milestone for friction with the plugin's process and add what isn't logged yet to the feedback log, one entry per item, in the format `wrap` step 4 uses.

7. **Record** the close in the doc's last log line: what each step found and what was done, one clause each (`Docs: … Ideas: … Instructions: N lines. Skills: … Candidates: … Feedback: N entries. For planning: …`). The last clause lists what the next plan mode should pick up: future work no milestone owns, homes kept but unwritten. Set the doc's status to done; mark the milestone done in `now.md` (next step: plan the next milestone, if the roadmap has one) and in the roadmap, if its rows show status.

## Never

- Commit, push or merge: the wrap does that.
- Delete an idea, drop a roadmap row or remove a skill without the user's yes.
- Write project details into a feedback entry.
