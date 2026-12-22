# 0051. Unattended runs: the brief is the yes for the run's own branches and draft PRs, and nothing else

- Status: Accepted; amended by [0057](0057-standing-permission-and-intake-fixes.md) (interactive sessions: a standing permission in the instructions file also counts; unattended runs unchanged)
- Date: 2026-12-19
- Partly supersedes: [0009](0009-wrap-tied-to-shipping.md) and [0035](0035-early-push-for-remote-only-checks.md) (a run's wrap commits, pushes and opens a draft PR with no yes in the session)

## Context
The process says git steps never run without a yes, and a go-ahead the host remembers across sessions doesn't count (`P-wrap`). A headless loop can't ask. In PR 1's loops ([record](../verification/m8-trial-runs.md), findings 8 and 9) every ask became the agent's own call: it read "finish with the wrap as far as it can go" as the yes for a local commit, skipped the wrap's offers to add gates and create a remote, and committed under the machine's global git identity. Nothing went wrong, but only because the brief happened to rule out the remote. A run needs to know, in writing, which asks the brief answers.

## Decision
**The brief, agreed in the setup session ([0050](0050-unattended-run-lifecycle.md)) and handed to the driver by the user, is the maintainer's yes for the run's own work on its own branches, and nothing else.** It is a written yes for one run, not a go-ahead the host remembers, so the `P-wrap` rule still holds for interactive sessions.

The brief covers:
- creating work branches, and committing on them;
- pushing those branches and opening **draft** PRs from them, where the project has a remote;
- the wrap's own steps up to the draft PR: checkpoint, consistency pass, gates.

It never covers, whatever the brief says:
- merging, unless the merge mode (PR 5, its own ADR) is on for this run;
- pushing to the main branch, force pushes, deleting branches the run didn't create;
- creating a remote, changing repository or account settings, tags and releases;
- anything public beyond the draft PR: issues, comments, sending feedback;
- changing the project's permission settings (those are written only in the setup session, with a yes; [0052](0052-unattended-permissions.md)).

Each ask in the skills, in a run:
- `start`'s goal confirmation → the next item from the brief and `now.md`.
- The wrap's yes for git steps → the brief, as above; the wrap ends at a draft PR (with no remote, a commit on the work branch).
- Offers (add gates, create a remote, send feedback, retrofit) → not taken; listed in the morning report for the review session.
- Calls only the maintainer can make → parked as a proposed decision record plus a question, or decided under a delegation ([0055](0055-unattended-delegation.md)).

**Two kinds of yes, kept apart.** The brief is a yes for *actions* (the git steps above), for one run. A delegation ([0055](0055-unattended-delegation.md)) is a standing yes for *decisions* of one kind, across runs. A delegation is written in a project file the maintainer agreed to, can be read and withdrawn, and so isn't a go-ahead the host remembers either. It decides what the run's work says, never what the run may do: a decision taken under it still lands only on a work branch and a draft PR, is listed in the morning report, and can be reversed in the review session. No delegation covers anything on the "never" list.

The run commits as the identity the setup session checked, set in the project's own git config, and each commit carries a trailer naming the run (`Unattended-run: <run id>`), so the review session and `git log` can tell the run's commits apart without a separate author.

## Consequences
- What a run may do outward is fixed before it starts, and the deny rules in the run's settings file enforce the "never" list where the host can ([0052](0052-unattended-permissions.md)); the brief alone isn't the guard.
- PR 3 changes the "yes" lines in `AGENTS.md`, `catalog/templates/AGENTS.md` and `P-wrap` to say a brief's scope is the yes for an unattended run, so a run follows its own instructions file. Projects set up earlier keep the old line until retrofit offers the new one; their runs would then stop at a local commit, which is safe.
- The commit trailer is new; the wrap writes it in unattended mode (PR 3).
