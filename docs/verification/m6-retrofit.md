# M6 retrofit runs: two of the maintainer's earlier projects

*Run 2026-12-15 (M6 PR 12), plugin 0.8.0, Claude desktop app (Code tab), Windows 10. Each run took place in the project's own repository and ended in a PR merged there. The projects are described generically (public-repo rules). M6's done-when (plan §14) asks for at least one existing project upgraded.*

**Result:** both retrofit PRs merged, so **M6's done-when is met**. Run A is the data project that PR 12's row names. Each run turned up findings; the bigger ones go to PR 12.5 (below).

## Before the runs

On the maintainer's machine, the user-scope install was still 0.7.0, even though auto-update had run that evening. `claude plugin update aips@aips --scope user` brought it to 0.8.0. The desktop app's plugin settings went on showing 0.7.0 until the app reloaded. A stale local-scope install (0.6.9) for another project folder came up in `installed_plugins.json` too. In that folder it would have won over the user install ([`hosts/claude/notes.md`](../../hosts/claude/notes.md), "Scopes").

## Run A: adopt path

**Project:** a solo data project (Python, dbt on DuckDB, a private repo, CI with lint, SQL lint and tests). It had never used the plugin, but it had grown its own process: a `CLAUDE.md`, `now.md`, ADRs, milestone docs, and seven `.claude/commands/` files: its own start and wrap, ADR and milestone-planning commands, and three domain checks (leakage, calibration, an efficiency review).

- `start` saw no `.setup/` and offered retrofit. ✓
- Answers were drafted from the project's files, each with its source (`CLAUDE.md` sections, `ci.yml` for the gates, `gh repo view` for the remote). It asked eight gap questions, each with a suggested answer. ✓ Answers already in `CLAUDE.md` stayed there, and `AGENTS.md` points to them (ADR 0045). ✓
- The doc map was built from the existing docs: 20 rows in five groups, including the data docs (architecture, dbt YAML, data sources, glossary). ✓
- **The maintainer overrode the default** and asked for the plugin's start and wrap instead of the project's own. Retrofit then archived the project's start, wrap, ADR and milestone commands with `git mv` and pointed `CLAUDE.md`'s checklists at the plugin. It moved the three domain checks to `.claude/skills/`. The skill text has no step for this: it treats the project's own commands only as files to move to the newer format. Finding 1.
- Step 4 flagged `git commit *`, `git push *` and `gh pr *` on the allowlist, and they were removed on a yes. Later in the session, `git push *`, `gh pr create *` and `gh pr merge *` were back in the file, and the agent kept them as the user's choice. Finding 5.
- One gate (`uvx ruff@…`) couldn't install on Windows because of a file lock in uv's cache. The agent switched it to `uv run ruff` at the same pinned version. That's specific to this project, so nothing for the plugin.
- The wrap: the gates passed (about 1,050 tests). A pre-commit hook fixed a trailing newline and stopped the first commit, so the agent re-staged and committed again. The PR opened, but **the wrap stopped before the merge** because CI hadn't reported yet. The maintainer then had to say twice that they wanted the merge done without being asked. Finding 2.
- Retrospective: two entries in the project's feedback log (threshold mode, below the threshold).
- **Merged** in that repository (squash, branch deleted).

## Run B: upgrade path

**Project:** a solo writing and research project (Python tooling, a static site, a private repo, CI with five checks), set up with plugin 0.1.0.

- `start` showed the one-line offer ("set up with 0.1.0, installed 0.8.0"). ✓ Feedback was skipped because the project's mode is `private`. ✓
- The project had nine uncommitted files of work in flight, and retrofit's clean-start rule clashed with them. The agent stashed them, did the retrofit on a branch from main, wrapped it, and wrote the restore steps into `now.md`. That worked, but the skill doesn't describe it. Finding 3.
- It read releases 0.1.0 to 0.8.0 and named the ones with nothing to change. ✓ Changelog items became before-and-afters on the plugin's sections of `AGENTS.md`, each approved on its own. ✓ The baseline found a missing Gates section, a missing `.gitattributes`, and a planned roadmap row for the doc map. ✓
- **A missing settings file:** `P-permissions` was on, but no settings file had ever been written. Step 4 says to leave a missing file out on the upgrade path. The agent offered one anyway, because the maintainer had asked for the plugin's defaults. Finding 4.
- **The gates against CI:** a check of the Gates section showed that one local gate ran a validator without the `--base origin/main` flag that CI passes on PRs. The gate was changed to match. Nothing in the skill asks for this comparison. Finding 6.
- The maintainer asked for the merge to happen without a second prompt (finding 2), and wanted push and merge allowed. The agent wouldn't write those allow rules: it doesn't loosen its own permission checks. It explained that they belong in `.claude/settings.local.json`, and it took two rounds to settle which settings file holds what. Finding 5.
- Retrospective: four entries, kept local (`private` mode). They matched findings 3, 4, 2/6 and 5.
- **Merged** in that repository (squash, branch deleted).

## Findings

| # | Finding | Seen in | Home |
|---|---|---|---|
| 1 | A project's own commands or instruction-file sections that do the same job as a plugin step (start, wrap, ADR, milestone) are kept by default. The maintainer wants to see how each differs from the plugin's, then pick: the plugin's (yours archived), keep yours, or take named pieces of the plugin's into yours. No default. | A (B had none) | PR 12.5, ADR 0047 |
| 2 | The wrap leaves the PR open when checks haven't finished ("leave it open and say so"). In both runs the maintainer wanted one yes to cover waiting for the checks and merging once they're green. | A, B | PR 12.5 (wrap) |
| 3 | The clean-start rule has no way through work in flight. The stash, branch from main, wrap, restore flow worked. | B | PR 12.5 (retrofit, "Before you start") |
| 4 | The upgrade path leaves out a missing settings file even when `P-permissions` is on. | B | PR 12.5; amends ADR 0046 |
| 5 | Outward-facing allow rules: the user may want them, but the agent won't write them, and which file they go in isn't said up front. | A, B | PR 12.5 (retrofit step 4 wording) |
| 6 | Gates that drift from CI aren't caught. The adopt path drafts the gates from CI, but nothing compares them later. | B | PR 12.5 (retrofit) |

## Idea triggers (PR 12's row)

- **`pattern-domain-audit`:** looks hit. Each project had built its own multi-step correctness check: A has a leakage check and a calibration check, B a source and quote check. That's two projects with the same kind of project-local audit skill, which is the idea's trigger. The M6 close decides.
- **`data-project-doc-spec`:** not hit. Run A's existing data docs (architecture, dbt YAML, a glossary) filled the doc map rows, and nothing showed the suggested rows falling short.

## Still open

`now.md`'s two questions from PR 11's trials didn't come up: the baseline proposing `AGENTS.md`/`now.md` without interview answers (B already had both), and a `patterns` list without core IDs. They stay open.

## PR 12.5's live checks: `retrofit` 0.9.0 on two throwaway projects

*Run 2026-12-18, plugin 0.9.0 (user scope, installed by hand: auto-update didn't bring it), Claude desktop app, Windows 10. Each project ran in its own desktop session, started from the maintainer's session, which relayed the maintainer's answers as messages; the maintainer answered trial B's work-in-flight question in that session directly. Both projects were tiny, built for the check, with no remote and no CI, and not kept. Nothing was committed or wrapped.*

**Result: PR 12.5's retrofit done-when is met.** The wrap half (a wrap that merges once the PR's checks pass) is left to PR 13's own wrap, as planned.

**Trial A: adopt path, the project's own start command.** A Python CLI with `CLAUDE.md` and `.claude/commands/start.md` (run the tests, pick the top TODO item, show the log, confirm the goal).
- Drafted the answers from `CLAUDE.md`, the README and `TODO.md`, each with its source, and asked 11 gap questions. ✓
- Step 2.5: it listed what only theirs does (tests first, TODO pick, git log), what only the plugin's does (fetch and pull, `now.md`, merged-PR check, missed wrap, feedback, inbox) and what both do, then offered A, B and C with no default. ✓
- Choice A (the plugin's): `git mv` to `.setup/archive/.claude/commands/start.md`, content unchanged, and one pointer line at the top of `CLAUDE.md`'s "Session routine". It wrote nothing for B or C. ✓
- Settings file offered and written (P-permissions on): read-only rules plus the gate, nothing outward-facing, valid JSON. ✓

**Trial B: upgrade path from 0.6.0, work in flight, no settings file.** A recipe site, `P-permissions` on, one changed and one new file uncommitted on `main`.
- Before anything else it offered the three choices (set aside, commit first, go on knowingly), with no default, and wrote nothing. ✓ On "set it aside" it stashed the work, untracked file included, branched `chore/retrofit` from `main`, and added the restore steps to `now.md`. ✓
- Read 0.6.1 to 0.9.0 and named the releases with nothing to change. ✓ Interview-dependent lines of the `AGENTS.md` template were left out, with the reason given (`now.md`'s open question from PR 11's trials: answered by this run). ✓
- Offered `.claude/settings.json` (item 15) because `P-permissions` was on. ✓ It held items 15 and 6 (`CLAUDE.md`) when the approval came as a message from another session: the host doesn't edit instruction or permission files on a relayed yes. That's the session's own rule, not the skill's, and a yes typed in that session would have written them.

**Findings** (for the M6 close to route; none blocks the done-when):

| # | Finding | Seen in |
|---|---|---|
| 1 | Choice A adds a pointer at the top of the replaced section, but "never reword" keeps the project's own line under it ("Use /start…"), which now names an archived command, so the file contradicts itself. | A |
| 2 | Step 2.6's format move is offered only with choice C; a command the user keeps (B) is never offered the newer format. | A |
| 3 | The upgrade path offers a new settings file without asking the status-line, `auto_enable` and `auto_update` questions; the agent used the defaults. | B |
| 4 | No rule tells plugin-written sections of the instructions file (step 3.4's baseline) from the project's own process steps (step 2.5); the agent went by matching headings. | B |
| 5 | The work-in-flight choice says one line in an existing `now.md`, which leaves its active-branch line ("none") wrong on the work branch. | B |
| 6 | A `patterns` list without the core IDs: the skill doesn't say whether it's a gap (the other open question from PR 11's trials); the agent treated it as one. | B |
| 7 | The retrospective logs only the user's points, so the agent's own "unclear in the skill" points are lost when the user has nothing to add. | A, B |
| 8 | Smaller: the settings template's `gh` read-only rules come in for a project with no PR host; the "catalog order" for pattern sections isn't defined; whether an existing README sentence can be the Requirements row's home; `.gitattributes` with `eol=lf` may show files as changed on Windows. | A, B |
