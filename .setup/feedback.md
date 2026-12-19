# Process feedback

Friction with the *setup process* (the AIProjectSetup skills and patterns), not with this project. The agent adds entries during wraps and the setup retrospective. Entries describe the process only: no names, paths, code or project details, because they may be sent upstream as a public issue (never in `private` mode, and only after you preview and approve them).

Mode: `feedback.mode` in `.setup/config.yml`. Entry format (setup retrospective entries use `new-project.<step>` in place of `P-<id>`):

```markdown
- YYYY-MM-DD · P-<id> · <plugin version> · <host> · friction|missing|unused|bug|outdated
  What happened (process only): ...
  Source: <public URL> · <what the page says>
  Suggestion: ...
  Sent: no
```

The `Source` line is only for `outdated` (the process contradicts current practice or a tool's docs): a public page and what it says instead. Other types leave it out.

## Entries

- 2026-12-01 · P-milestones · 0.3.0 · Claude Code · friction
  What happened (process only): The planning review's orphan check looked only at milestone rows and open questions, and missed planned work listed elsewhere in the plan (a table of patterns not yet built), which no milestone owned. It was found later by chance.
  Suggestion: Make the orphan check name every place in the plan or roadmap that lists future work (catalog tables, open questions, risks with mitigations to build), not only milestone rows.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/44 · 2026-12-04

- 2026-12-01 · P-docs · 0.3.0 · Claude Code · friction
  What happened (process only): Adopting the doc map on an existing project, the starter README row (what it is, what you need installed, how to run it) was too broad. The "what users need installed" part has its own trigger and urgency (same change, every time a requirement is added or dropped), so it had to be split into its own row. The single table also didn't scale past ~10 rows without grouping.
  Suggestion: Make "requirements: what users need installed or set up" its own starter row with a same-change trigger, and say in the template that rows may be grouped under headings.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/44 · 2026-12-04

- 2026-12-02 · P-start · 0.3.0 · Claude Code · bug
  What happened (process only): A session was paused and resumed in the desktop app with its work still uncommitted (the user was about to approve a wrap). The resume ran the session-start status, which found a session-end record newer than the state file with uncommitted files and reported a "possible missed wrap", pointing at a transcript with a different session id. Nothing had been missed; the session doing the work was the one reading the warning.
  Suggestion: On a resume, don't call it a missed wrap when the uncommitted work is on the current branch and the session is resuming (or word it as "uncommitted work from before the pause"); check whether a resumed session keeps its session id so the record can be matched.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/44 · 2026-12-04

- 2026-12-03 · P-start · 0.4.1 · Claude Code · missing
  What happened (process only): The state file's in-flight list held a "should be seen next session" check (a file a hook was expected to write at session start). The start steps have no step for checks like that, so it was only caught because the agent happened to look; it turned out the host didn't provide the input the hook relied on.
  Suggestion: In start step 2, also look for in-flight items that name something to confirm at the next session start, and check each one before proposing the goal.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/44 · 2026-12-04

- 2026-12-03 · P-feedback · 0.4.2 · Claude Code · bug
  What happened (process only): The start step counted unsent feedback entries by counting `Sent: no` lines in the log. The log's header shows the entry format, which also contains a `Sent: no` line, so the count read one too many and reported the send threshold as reached when it wasn't. The wrong count had also been copied into the state file.
  Suggestion: Count only entries under the log's `## Entries` heading (or mark the format example so it can't match), and use the same rule in start, wrap and any session-start hook.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/44 · 2026-12-04

- 2026-12-04 · P-start · 0.4.2 · Claude Code · friction
  What happened (process only): The start steps ran and proposed a goal, then the session sat idle while another session on the same project finished and merged two pieces of work. When the user came back, the start report (state file, uncommitted change, feedback count, proposed goal) was out of date. It was only noticed because a follow-up question made the agent read the files again.
  Suggestion: Before acting on a start report after a gap, or before the first edit, check whether the main branch or the state file has changed since start ran. If it has, say so and run start again.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/44 · 2026-12-04

- 2026-12-04 · P-milestones · 0.4.2 · Claude Code · missing
  What happened (process only): A PR's done-when could only be checked after merging, because the platform serves the file it adds only from the default branch. Planning hadn't noticed, so the wrap had to write the state file as "merged, check not yet done" and move the check to the next session.
  Suggestion: In milestone planning, ask for each done-when whether it can be seen on the branch; if not, say in the row that the check runs after merge and where its result is recorded.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/44 · 2026-12-04

- 2026-12-05 · P-milestones · 0.5.0 · Claude Code · friction
  What happened (process only): The milestone's last planned PR held the end-to-end run that proves the done-when, the milestone close, and several small items left over from earlier PRs. It didn't fit one session and was split in two partway through. The close, which comes last, was the part pushed into a second session.
  Suggestion: In the PR table, plan the milestone close as its own small PR after the done-when PR, and give leftover small items a PR of their own or attach them to earlier PRs, not to the PR that proves the done-when.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/51 · 2026-12-08

- 2026-12-05 · P-adr · 0.5.0 · Claude Code · missing
  What happened (process only): An early decision record stated a component's rules as lists (the commands it may use, the config keys it reads, what each part does). Later changes added to all three over several PRs and records, and none of them updated the lists or marked the old record as partly superseded. Only the milestone close's doc pass found it, so across two milestones the record still read as the contract while being wrong.
  Suggestion: In the decision-record pattern and the wrap's consistency check: when a change adds to a list that an earlier record states as a rule, write the partly-superseding record (or a status-line note) in the same change.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/51 · 2026-12-08

- 2026-12-07 · P-milestones · 0.5.1 · Claude Code · missing
  What happened (process only): Milestone planning drafted the last PR with the done-when run and the milestone close together, the exact shape an unsent feedback entry from the previous milestone's close warned against. The planning review reads the roadmap and the ideas, but not the feedback log, so it was caught only because the wrap happened to read the log.
  Suggestion: In the planning review, read the unsent feedback entries for the planning patterns (milestones, ideas) and apply them to the new plan, before they're sent upstream.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/51 · 2026-12-08

- 2026-12-07 · P-start · 0.5.1 · Claude Code · bug
  What happened (process only): The local main branch was three merged PRs behind the remote (they were merged from cloud sessions). The start steps read the local current-state file, saw an older next step, and found no missed wrap, so the first report proposed work that was already done. Only an unrelated branch listing showed the remote was ahead.
  Suggestion: In the start skill's staleness step, fetch first and compare the local main branch with the remote's; if the remote is ahead, say so and pull (or offer to) before reading the current-state file.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/51 · 2026-12-08

- 2026-12-08 · P-wrap · 0.5.1 · Claude Code · friction
  What happened (process only): A change could only be verified remotely (CI runs on pull requests; a hosted preview builds from a pushed branch), but the working agreement says commits, pushes and PRs happen only inside the wrap. The session had to stop, ask for an exception, then commit, push and open a draft PR mid-work, with planted test commits to revert. Nothing in the wrap pattern says how that early push relates to the wrap.
  Suggestion: In the wrap pattern and the instructions template: allow pushing the work branch and opening a draft PR before the wrap when a check runs only remotely, with the user's yes; the wrap then checkpoints, commits the rest, marks the PR ready and merges (squash keeps the test commits out of main).
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/51 · 2026-12-08

- 2026-12-09 · P-wrap · 0.6.0 · Claude Code · friction
  What happened (process only): In a first wrap, the fresh-context reviewer for the consistency pass listed the project's files with a plain directory listing, missed a dot-folder, and reported a mapped home as possibly missing though it was tracked. The session had to check and dismiss the finding.
  Suggestion: In the wrap's consistency pass, tell the reviewer to list the project's files from version control (tracked and changed files), not from a directory listing, so hidden folders count.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/79 · 2026-12-15

- 2026-12-14 · P-start · 0.6.6 · Claude Code · friction
  What happened (process only): The start step repeated a "waiting on the maintainer" item from the state file (a hosting setting to turn on) that the maintainer had already done. It could have been checked with a read-only command, and the user had to ask whether anything showed it was still pending.
  Suggestion: In start's staleness step, check blocked items the same way as in-flight ones: when one names something a read-only command can confirm (a setting, a redirect, a merged PR), check it before listing it, and report what was seen.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/79 · 2026-12-15

- 2026-12-15 · P-start · 0.6.8 · Claude Code · friction
  What happened (process only): The state file left a check for "the next session start": the result of a scheduled run due the following morning. The next session started the same evening, before the run, so start listed the check as not yet possible and the maintainer had to come back the next day to finish the step.
  Suggestion: In P-now and checkpoint, give a check left for the next start a "not before" date or time when it waits on something scheduled; start skips it (one line: when it can be checked) until then and keeps it in the state file.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/79 · 2026-12-15

- 2026-12-15 · P-inbox · 0.6.8 · Claude Code · missing
  What happened (process only): At start, inbox triage proposed an idea file for an item that named the maintainer's own possible projects. Every triage home is a committed file, and the project's remote is public, so the maintainer had to ask for a local-only home (an idea file kept out of git).
  Suggestion: In start and wrap triage, when an item holds personal or private details and the remote isn't local, say so and offer a gitignored home (or keeping it in the inbox) next to the committed ones.
  Sent: yes · https://github.com/JonCrenshaw/AIProjectSetup/issues/79 · 2026-12-15

- 2026-12-19 · P-start · 0.9.1 · Claude Code · bug
  What happened (process only): The state file left a check for the next session start: whether a plugin release had arrived through auto-update. The start step checked it at once and reported "not arrived", but the host's auto-update runs after a random delay of up to ten minutes after the session's first message. A minute later the release was installed. The wrong result was nearly carried into a feedback entry and a plan change.
  Suggestion: In start step 2, when a check left for the next start depends on something the host does a while after the session starts (an update, a scheduled sync), say so and check it again before the first edit (start step 6 already re-checks there), or report it as "not yet known" rather than "no".
  Sent: no
