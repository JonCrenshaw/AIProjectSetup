# M5 newcomer test: the live guide, end to end

*Run 2026-12-09 (M5 PR 10), as set out in ADR 0033 point 6: a paper run, then a live run. Claude desktop app (Code tab), Windows 10. M5's done-when (plan §14): a newcomer can install the plugin and set up a project using only the live guide.*

**Result:** passed once the fixes below were made. With these fixes, every step needs only the site and what the plugin itself shows. The fixes go live when this PR merges. The fixed pages are checked live at the next session start.

## Paper run

A fresh-context subagent whose only tool was web fetch read the live site (home, tutorial, Claude Code page) and wrote down every step from install to the first wrap. It was told not to fetch github.com or any repository file. Verdict: **with gaps**. It raised 15 questions. Each was checked against the source:

| Question | Outcome |
|---|---|
| Desktop-only install sent the reader to the README on github.com | **Fixed.** The tutorial (step 2) now holds every install route: the CLI commands, the desktop app (`/plugin marketplace add` in a session, then **+** → **Add plugins**), one-project scopes, the check and updating. The README keeps the two CLI commands and links there. The doc map's README and tutorial rows say so. |
| No expected output after install | **Fixed.** The `/aips:` list of eight skills is named as the check, with what to do if they're missing. |
| Local-only wrap: step 7 "ends here", step 10 "back to a clean main branch" | **Fixed.** Step 7 says steps 8–10 are skipped and gives the two git commands for a local merge. Step 10 is marked as for projects with a remote. |
| First wrap "names the remote it would create", for a local-only project | **Fixed.** That happens only for a project set for a private or public remote. |
| Trusting the folder isn't mentioned | **Fixed** in tutorial step 3. |
| "Main branch" never defined | **Fixed:** the repository's default branch, `main` or `master`. |
| Is a wrap allowed with no check commands? | **Fixed:** it carries on without them. |
| Why decline the recovery checkpoint after declining the setup commit | **Fixed:** the uncommitted files are the setup's own. |
| What the first change should be | **Fixed:** the goal from `now.md`; keep it small on a first try. |
| Requirements link to the README | Not needed for a step: the tutorial lists the requirements in short. |
| Config keys, feedback issues and Claude Code docs links leave the site | Reference links, not steps. |
| Pattern, Codex and other-tools pages not read | Not needed for the path. |

## Live run

**Install (step 1).** The first live session ran the two CLI commands. There was no `claude` on the PATH (desktop app only), so it used the app's bundled CLI. `marketplace add` failed: the maintainer's machine registers `aips` from the local checkout (`extraKnownMarketplaces`), which a newcomer doesn't have. `install` succeeded from that local source. The maintainer then removed the local registration and installed from GitHub by the tutorial's new desktop route. In this repo's folder `/aips:` showed five skills, from a stale local-scope `0.1.0` install left by earlier tests. In the test folder it showed all eight from the user-scope `0.6.0` install. Both are recorded in [`hosts/claude/notes.md`](../../hosts/claude/notes.md), and the Claude Code page's "Updates" note now says to keep only the user-scope install. The first session also saw the skills load into its open session after a delay, without a restart.

**Steps 2–5.** A fresh session in an empty folder outside the repo (`aips` 0.6.0 from GitHub; Git 2.33, Python 3.11), reading only the live tutorial and the plugin's own output:

- `new-project`: the folder check, the 11-step interview, the file list before any write, the `git init` offer, one setup commit on `main`. Repository `local`, feedback `private`, gate `python hello.py`.
- `start`: no remote, so no fetch. Clean tree, no missed wrap, feedback skipped (private). It proposed the goal from `now.md`.
- One change: `hello.py` and a README.
- `wrap`: checkpoint, a consistency pass by a subagent (clean), a feedback entry, the gate passed, file list and yes. Commit `feat: add greeting script` on `feat/greeting-script`. Push, PR, merge and the return to `main` were reported as skipped, and the session stayed on the work branch. No remote was created and nothing was pushed.

Verdict: **yes**, with small gaps:

| Gap | Outcome |
|---|---|
| How to merge a local-only wrap | Already fixed by the paper run (step 7's commands). |
| Name of the first branch (`git init` on Git 2.33 defaults to `master`) | Covered by the "main branch" definition. The session used `git init -b main`. |
| Whether a gate may name a file that doesn't exist yet | **Fixed:** interview step 8 says gates run only at each wrap. |
| The session-start status doesn't show in the setup session | **Fixed:** the tutorial says it shows from the first session after setup. |
| Basics may ask how public-facing output reaches people | **Fixed:** added to interview step 1. |
| Which Python command to use in a gate on Windows | General knowledge, not a guide gap. |
| The consistency-pass reviewer listed files with `ls` and missed `.claude/` | The skill doesn't say how the reviewer lists files. Logged as process feedback (`P-wrap`) for the PR 11 close. |

**Limits.** In steps 2–5 one agent session played both the newcomer and the agent, answering the interview with made-up answers, so no person read the questions one at a time. A real person's run is added here if one happens. The desktop install route was followed by the maintainer, who knows the project; it hasn't yet been followed by a newcomer. The GitHub path (push, PR, merge) wasn't part of this run; M4 tested it.
