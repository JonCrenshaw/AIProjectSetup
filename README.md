# AIProjectSetup

A plugin and guide for setting up and running projects with an AI coding agent: how to start, keep context across sessions, record decisions and lessons, finish sessions cleanly, and keep improving the setup over time.

> **Status: early (M3 to M6 done).** The core session skills and the setup interview install in Claude Code; hooks, the recovery agent and settings templates ship in 0.4.0, sending process feedback upstream (previewed and approved) in 0.5.0, the `milestone` skill in 0.6.0, `retrofit` for existing projects in 0.7.0 (host settings in 0.8.0), a wrap that waits for the PR's checks and merges once they pass in 0.9.0, a deeper setup interview with a vision doc in 0.10.0, and skills that can work through a written brief unattended in 0.11.0 (the script that runs one loop after another is still to come). The guide is at **https://aips.joncrenshaw.net/**; new users start with its [tutorial](https://aips.joncrenshaw.net/tutorial.html). The design is in [`docs/plan.md`](docs/plan.md) and the decisions behind it are in [`docs/decisions/`](docs/decisions/).

## What it will be

- **A plugin** that holds the *process*: a setup interview for new projects, session start / checkpoint / wrap skills, decision records, lesson routing, context handling, and a feedback loop.
- **A guide** that explains the *why* behind every pattern, in plain language, including when you don't need it.
- **A pattern library and templates** that the setup interview builds from, and that you can copy by hand if your tool doesn't support plugins.

Built for Claude Code first. Skills are tool-neutral, and each tool gets an adapter under [`hosts/`](hosts/), so others (Codex, Gemini and more) can be added.

## How it works

What using it looks like, from the start of a project to a typical day.

1. **Setup interview, once.** In a new, empty folder, run `/aips:new-project`. The agent asks you to describe the whole idea and questions it in rounds until its structure holds, then asks what you know well, where a wrong answer would hurt, who decides what, which docs it needs, and which patterns to use. Then it shows the files it will write and writes them only with your yes. You get an instructions file (`AGENTS.md`), a current-state file (`docs/now.md`) with one next step, a decisions folder, a doc map (`docs/doc-map.md`) saying where each kind of explanation lives, a vision doc (`docs/vision.md`) if you want one, and `.setup/config.yml` holding the project's facts.
2. **The plan.** For anything bigger than a few sessions, write down the design and split it into milestones with the agent: what you're building, in what order, and what "done" means for each milestone. Decisions made along the way become numbered decision records (`/aips:adr`).
3. **Plan each milestone before coding it.** The first session of a milestone is a planning session. It starts with a review: the remaining milestones in the plan (is everything still wanted, in the right milestone, in the right order?) and the parked ideas in `docs/ideas/` (commit, keep or drop). Then it produces a short milestone doc in `docs/milestones/` with the goal, what's out of scope, and a table of PRs, each sized to finish in one session. `now.md` links the active milestone. `/aips:milestone` runs this review and, in the wrap of a milestone's last PR, the close.
4. **One PR per session.** Every session after that does one PR from the table:
   - **Start** (`/aips:start`, or just "start"): the agent reads `now.md` and the milestone doc, checks for stale state and for a previous session that ended without a wrap, sorts the notes inbox, and confirms the goal with you before editing anything. On Claude Code (from 0.4.0), a hook adds a short status at session start, so this begins with the facts already in front of it, and after a missed wrap an agent reads the previous session's transcript and proposes what to file.
   - **Work.** Decisions, lessons and state changes are saved as they happen, not at the end. `/aips:checkpoint` saves the current state to disk at any time without touching git.
   - **Wrap** (`/aips:wrap`): update `now.md` to exactly one next step, check the docs still match the change, sort the notes, run the project's checks, then commit, push, open the PR and merge once its checks pass. The agent does nothing in git without your yes, given each time or once as a standing permission in `AGENTS.md`. In an unattended run, the brief you agreed to beforehand is the yes for its own branches and draft PRs, and it never merges.
   - The next session picks up from `now.md`, so nothing depends on the agent remembering the last conversation.

**Parking a thought.** When something comes up that isn't for right now, you don't have to stop. Either add a line to `notes.txt` (a gitignored scratch file) yourself, or say "note: …" in the chat and the agent appends it and carries on. At the next start or wrap, the agent proposes a home for each note: do it today, a line in `now.md`, a milestone (for work you've committed to), an idea file (for anything not yet committed), the plan, a decision record, or drop it. Nothing moves without your agreement.

## Requirements

This is the full list. Installing each one is up to you; follow its own install guide.

**Required**

- **Claude Code** with plugin support: the CLI, the desktop app (Code tab), or an IDE extension.
- **Git**, and a working understanding of commits, branches, remotes and pull requests. The agent runs the git commands, but you approve every commit, push and merge, so you need to know what you're approving.
- **On Windows: Git Bash**, which comes with Git for Windows. The plugin's hooks (added during M3, released in 0.4.0) and the status line script the setup interview can add to your project are shell scripts that Claude Code runs with Git Bash. The recovery agent also runs shell commands (`grep`, `sed`) through Claude Code's shell tool. Without Git Bash, the hooks fail with an error notice and the skills still work, including the merge guard, which then lets `gh pr merge` through unchecked on Claude Code v2.1.295 or later (the wrap's yes still holds). On macOS and Linux, nothing extra: the hooks run with the system `sh`.

**Optional**

- **A remote git host and its command-line tool**, signed in (for example GitHub and the GitHub CLI, `gh`). The wrap uses it to create the remote, open the PR and merge. Without it, the wrap stops after the commit or push and gives you a compare link. A project kept local needs only git.
- **A GitHub account**, to send process feedback to this repo as issues (always with your approval).

Nothing else: no Node, Python or jq.

## Install (Claude Code)

The plugin and its marketplace are both called `aips`. From a terminal, add the marketplace once per machine, then install the plugin for every project:

```
claude plugin marketplace add JonCrenshaw/AIProjectSetup
claude plugin install aips@aips --scope user
```

Installing from the desktop app, for one project only, checking it worked, and updating later: the guide's [tutorial, step 2](https://aips.joncrenshaw.net/tutorial.html#2-install-the-plugin).

### Skills

- `/aips:new-project`: setup interview for a new, empty project. In a project that already has work, `start` offers `retrofit` instead.
- `/aips:retrofit`: bring an existing project onto the plugin (it reads what's there and asks only the gaps), or a project set up with an older version up to date. Proposes every change first and hands the commit to the wrap. Since 0.7.0.
- `/aips:start`, `/aips:checkpoint`, `/aips:wrap`: start, save and finish a session.
- `/aips:adr`, `/aips:lesson`: record a decision; route a lesson to where it belongs.
- `/aips:milestone`: plan the next milestone (a review of the whole roadmap and the parked ideas, then the doc) or close the current one (doc map pass, ideas pruned, instructions file size, unused skills and skill candidates, feedback summary). Since 0.6.0.
- `/aips:send-feedback`: send the project's process feedback here as one public issue, after you approve the exact text. `start` and `wrap` offer it when enough has built up.

This is early and changing; see [`docs/now.md`](docs/now.md) for current status. Install steps follow the [Claude Code plugin docs](https://code.claude.com/docs/en/plugins/install); check there if a menu has moved.

## Feedback

Projects set up with the plugin capture process feedback and offer to send it here as a GitHub issue, always with your approval. Feedback describes the process, never your project. **Issues on this repo are public**, and edits to an issue stay in its history, so you see the exact text before anything is posted. You can also send feedback by hand with the [process feedback form](https://github.com/JonCrenshaw/AIProjectSetup/issues/new?template=process-feedback.yml).

## License

[Apache-2.0](LICENSE)
