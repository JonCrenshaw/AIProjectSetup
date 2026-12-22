# AGENTS.md

Working agreements for AI agent sessions on this project. Read this at the start of every session.

---

## What this project is

**{{project_name}}**: {{project_description}}

- **How it reaches people:** {{distribution}}
- Current state: [`{{paths.now}}`]({{paths.now}}). Decisions: [`{{paths.decisions}}`]({{paths.decisions}}).
- **Load-bearing principle:** {{load_bearing_principle}}. *If a change would {{principle_symptom}}, it's wrong; stop and discuss.* A change that would break it needs a decision record first.

**Who is the authority on what.** The user decides {{user_decides}}. The agent researches {{agent_researches}}, drafts, flags trade-offs, and says how sure it is (check sources; don't state from memory).

- The user is expert in {{user_expert_areas}}: be brief there.
- The user is new to {{user_new_areas}}: explain as you go.

**Where wrong answers would hurt.** Check these before calling any work done:

{{correctness_principles}}

---

## Session start

Run the `start` skill. Without it: fetch and pull the main branch if the remote is ahead, read this file and `{{paths.now}}`, check whether it is stale, and confirm the session goal before editing.

## While working: save as you go

- A decision is made → write a decision record now (`adr` skill), in `{{paths.decisions}}`.
- A lesson is learned → route it to where the next mistake would happen (`lesson` skill): a test, a skill, a code comment, this file. Not a lessons file.
- The project's state changes (next step, blocker, work in flight) → update `{{paths.now}}` (`checkpoint` skill).
- Writing an explanation → put it where the doc map ([`{{paths.doc_map}}`]({{paths.doc_map}})) says; if no row fits, add one.
- Parallel work, long or noisy output, or a review that needs fresh eyes → delegate it and keep only the summary.
- At a step boundary in a long session → offer to checkpoint and continue in a fresh session.

## Finishing: wrap

Offer to wrap (`wrap` skill) when a piece of work looks finished or the user signals they're done. Never run its git steps without a yes. Commits, PRs and merges happen only as part of a wrap, except an early push of the work branch and a draft PR, with a yes, when a check runs only remotely. Merges happen only in the wrap. In an unattended run, the run's brief is the yes for its own work branches, commits, pushes and draft PRs, and for nothing else.

{{pattern_sections}}

---

## Conventions

{{conventions}}

- Keep this file under ~150 lines. Checklists that grow belong in skills.
