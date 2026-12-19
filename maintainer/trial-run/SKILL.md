---
name: trial-run
description: Maintainer only, not shipped. Try a plugin skill on a throwaway project built for the check: plant the conditions a done-when needs, run the skill there (headless, a relayed desktop session, or a fresh-context agent), and record what happened in docs/verification/. Use when a PR's done-when asks for a trial or live check on a throwaway project.
---

# Trial run

Written at M8 PR 1, after M6 worked these steps out from memory three times (PR 10's and PR 11's trials, PR 12.5's live checks). A trial checks the **installed** plugin, as a user gets it, on a project nobody minds losing.

## 1. Plan the trial

Before building anything, write down, in the session:

- **The done-when** it checks (the milestone doc's PR row), word for word.
- **Planted conditions:** each condition the project must have, and which skill step it exercises (for example "uncommitted files on `main`: retrofit's work-in-flight choice"). One condition per thing to see; a project may carry several.
- **The run mode** (step 3) and **what counts as a finding**: a stop the done-when didn't expect, a step skipped or taken wrongly, a blocked action, a cost.
- **A budget:** loops, and a spend cap per loop for headless runs.

Show the plan to the maintainer before building.

## 2. Build the project

- **Where:** a new folder next to this checkout (`../aips-trial-<slug>/`), never inside it: a project inside the checkout picks up this repo's instructions file and hooks. One folder per trial project.
- **What it is:** pick one from the maintainer's gitignored `docs/ideas/test-projects.md` first; otherwise the smallest project that carries the conditions. Keep it tiny: a README, a few files, one test if the trial needs a gate.
- **Setup state:** `git init`, a first commit, then the planted conditions. A project that needs the plugin already set up gets it from a real `new-project` or `retrofit` run, not by copying files, unless the condition is a hand-edited setup.
- **A remote** only if the trial needs push, PRs or CI: a private throwaway repository, created with the maintainer's yes (outward-facing). Note its name for step 6.
- **Plugin version:** check which copy the folder loads (the host adapter's "Scopes" note): a stale local- or project-scope install wins over the user one. Write the version into the record.
- **CLI version (headless runs):** a loop started from a shell runs the `claude` on the PATH, which updates separately from the desktop app's own copy. Before the first loop, run the CLI's update command and compare `claude --version` with the version the desktop sessions run. On the maintainer's Windows machine the desktop keeps its copies in `%LOCALAPPDATA%\Claude-Data\<id>\claude-code\<version>\` (seen 2026-12-19, not documented; the newest folder is the one in use); a session's transcript also records its version. Record both versions; a mismatch is a finding, not something to work around.

## 3. Run it

Pick the mode by what the done-when needs to see:

| Mode | How answers reach it | Use when | Watch for |
|---|---|---|---|
| **Headless** | None during a loop. Each loop is a fresh non-interactive session started from a brief; where it stops to ask is the finding. An answer can go in as the next loop's prompt. | The question is what happens with no one there (unattended runs), or where a skill stops for a yes. | The host adapter's notes for the flags (permission mode, turn and spend caps, JSON output). Keep the run's JSON result: it has the cost, turns and whether it ended in error. |
| **Relayed** | A real interactive session in the project, started from the maintainer's session, which passes on the maintainer's answers as messages. | The done-when needs the real interview or real choices, on the real host. | The host may refuse to edit instruction or settings files on a yes relayed from another session (M6 PR 12.5). That's the session's own rule: have the maintainer answer in that session directly for those. |
| **Simulated** | A fresh-context agent runs the skill's text with answers written in the brief. | A quick check of a skill's logic before a live run. Not proof of host behavior. | It reads the checkout's skill, not the installed one: say so in the record. |

For every mode:

- **The prompt or brief** is written before the run and kept in the record (scrubbed, step 5). Ask for nothing beyond what a user in that position would say.
- **One loop, then look.** Read the first loop's result before starting the next, and change the brief only between loops, noting each change.
- **Nothing outward-facing from the trial** (push, PR, merge, issue) unless the plan names it and the maintainer said yes; a headless run's own settings deny the rest.

## 4. Record

In `docs/verification/<milestone>-<slug>.md` (the doc map's verification row), one file per trial, a section per later PR that reuses it:

- **Header line:** date, plugin version and scope, host and version, OS, mode, and whether anything was committed or wrapped.
- **Result first:** whether the done-when is met, in one line.
- **Per project:** what was planted, then what happened, one bullet per step it reached; ✓ for a step that did what the skill says, a finding number otherwise.
- **Headless loops:** a table per loop: prompt, turns, cost, how it ended (finished, stopped to ask, error, cap), stop points with the skill step that caused each, blocked actions.
- **Findings table:** # · finding · seen in · home (the PR, ADR or skill that takes it, or "close" for the milestone close to route).

## 5. Scrub before committing

The repo is public. Kept output (transcripts, JSON results, stream lines) loses before it's committed: absolute paths (write `<trial>/` and `<home>/`), user names and logins, email addresses, session and organization IDs, and anything about the maintainer's own projects (the test-projects pool stays gitignored: describe the project generically, as `m6-retrofit.md` does). Quote only the lines the record needs.

## 6. Clean up

- Ask before deleting the trial folders, and keep any a later PR in the plan reuses (say which in `now.md`).
- A throwaway remote is deleted only with the maintainer's yes, by the maintainer or on their yes.
- Background sessions or processes the trial started: stop them.

## Never

- Run a trial in this checkout or in one of the maintainer's real projects.
- Commit raw transcripts or unscrubbed output.
- Treat a simulated run as proof of what the host does.
