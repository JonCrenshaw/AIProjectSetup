# 0021. Three states for future work, and a roadmap review at milestone planning

- Status: Accepted
- Date: 2026-12-01

## Context
`P-ideas` described ideas as "worth keeping but not scheduled", so the ideas folder mixed work the project had decided on with work it hadn't. Ideas were reviewed only when a milestone closed, never when the next one was planned, which is when they can actually be scheduled. This repo had no ideas folder at all. Undecided items and decided-but-unscheduled work both went into the plan's open-questions section (§15), and nothing ever reviewed it. A maintainer note about documentation landed there and would have sat until someone remembered it.

The maintainer's rule (2026-12-01, now in AGENTS.md): a process decision about how this repo works must also scale to the plugin. So the fix goes into the shipped patterns, not only this repo.

## Decision
**Three states, one home each** (`P-ideas`):
- **Idea** (not committed): one file in the ideas folder.
- **Committed:** a milestone. That's the active milestone doc if it's for now, else the plan's row for a later milestone. There is no "committed but unscheduled" bucket: if no milestone can be named, it's still an idea.
- **Open design question:** with the work it blocks (that milestone's doc or row). A question with no work attached is an idea.

**Planning review** (`P-milestones`): before writing a milestone doc, read the whole remaining roadmap and the ideas folder, and decide with the user:
- this milestone's row: still wanted here?
- later rows: pull anything forward, or fix a row made wrong, mis-ordered or redundant by what was learned
- nothing orphaned: every committed item in exactly one milestone, every question with its work
- ideas: commit, keep or drop

Record the outcome in the doc's first log line. The prune at close stays. The review isn't repeated at close, since the next planning session runs it anyway.

Written into `P-ideas`, `P-milestones`, `P-inbox` and `start`'s triage homes, the milestone template, and the README's "How it works". Until milestone planning has a skill of its own, the review is a written step.

## Consequences
- Projects using `P-milestones` get one more planning step: a few minutes per milestone, no new config keys.
- A plan's open-questions section stops being a parking spot. In this repo, plan §15 now only points elsewhere. The documentation note became committed milestone M3.5, and the rest of "when ideas get considered" is an idea file.
- Still open, and parked as an idea: flagging a matching idea mid-milestone, easier intake, a planning skill.
- `retrofit` (M6) should add the step to the instructions file of projects set up earlier.
