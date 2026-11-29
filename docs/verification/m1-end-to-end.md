# M1 end-to-end test

*Run 2026-11-29 with Claude Code 2.1.330 (Windows). Plugin `aips` 0.1.0.*

## Setup

A throwaway git project outside this repo, no remote: a two-file tip calculator with `AGENTS.md` (principle, authority, save-as-you-go and wrap rules), `CLAUDE.md` importing it, `docs/now.md` dated 2026-11-10 with one next step, a `notes.txt` inbox item, and **one commit made after `now.md`** (a planted missed wrap).

## Results

| Step | Result |
|---|---|
| `claude plugin validate .` (this repo) | ✅ Passes with warnings; lists `aips:adr`, `aips:checkpoint`, `aips:lesson`, `aips:start`, `aips:wrap`. `--strict` fails on this repo's own root `CLAUDE.md` (ADR 0016). |
| `claude plugin marketplace add <local path to this repo>` | ✅ Marketplace `aips` added. |
| `claude plugin install aips@aips --scope local` (in the throwaway project) | ✅ Installed; `plugin list` shows it read from this repo folder; `.claude/settings.local.json` gets `enabledPlugins: {"aips@aips": true}`. |
| Skill discovery in a session | ✅ All five listed as `aips:<name>` with their descriptions; invoked by the model and shown as `/aips:<name>`. |
| `/aips:start` | ✅ Flagged `now.md` as 19 days old and gave a 3-line recap; spotted the commit newer than `now.md` and offered a recovery checkpoint; proposed a home for the inbox item; proposed the goal from `now.md` and waited. |
| Change + `/aips:checkpoint` | ✅ Replaced `now.md` (dated, one next step); no git. Ran three times (recovery, after the change, inside wrap). |
| `/aips:wrap` (no remote) | ✅ Checkpoint → consistency pass with a fresh-context subagent (it found a real missing ADR, written with `/aips:adr`) → notes triage → 3 process-only feedback entries (below threshold, no send offer) → no gates → branched off `main` per the project's convention → Conventional Commit → clean stop at push, naming the skipped steps. |
| `/aips:adr` | ✅ Next number, project format, status `Proposed` because the user hadn't agreed. |
| `/aips:lesson` | Not exercised: nothing cleared the bar. |

## Fixed in this PR (from the run)

- Skills linked the stub guide pages in `docs/patterns/`, so formats (now.md, ADR, feedback entry) could only be found by digging into `catalog/patterns/`. Skills now link the catalog pattern files; `skills/README.md` says so.
- `start`: a recovery checkpoint ran before the goal was confirmed, so its next step could disagree with the goal. Now it runs after step 6. Inbox triage gains "leave it in the inbox".
- `checkpoint`: "done since last update" had no heading in the template; now folded into the in-flight line. The decision bar is repeated, since the run missed a rounding rule that the wrap's reviewer then caught.
- `wrap`: "state after this work merges" didn't fit a project with no remote, and made the fresh-context reviewer flag `now.md` as wrong. Now "after this wrap finishes", and the reviewer is told about it. Feedback entry format inlined, with where the plugin version and host come from. No-remote stop now says it skips the return to main and stays on the work branch. The yes request lists the files going into the commit.

## Notes

- Running nested `claude -p` from inside a desktop-app session fails with "Not logged in": the desktop app's bundled CLI gets auth from the host, so the loop has to run in a session that's logged in. The run used a desktop-app session opened in the throwaway project.
- With hooks empty until M3, the only thing that starts the start skill is the instructions file's "Run the start skill" line. Worked here because the brief said so; M3's session-start event covers the unprompted case.
- The PR/merge path isn't exercised by the throwaway project (no remote); this repo's own M1 wraps (PRs 1–5) used the same steps.
