# 0022. Documentation standard: a doc map, as core pattern `P-docs`

- Status: Accepted; partly superseded by 0031 (the starter rows: five, with requirements split out)
- Date: 2026-12-01

## Context
Projects set up with the plugin had no plan for documentation. Explanations ended up wherever the session happened to put them, and the wrap's consistency pass asked a general question ("do the docs still describe what the code does?") with no list of which docs to check. This repo already has rules that are really rows of a map: the README **Requirements** rule, ADRs, `now.md` and verification notes. The maintainer has asked for documentation planning from earlier projects too, including data projects where every table and column needs a description. That makes two times. M3.5 ([`m3.5-documentation.md`](../milestones/m3.5-documentation.md)) set seven design questions. This record answers them using research gathered on 2026-12-01 (sources below).

What the research says, briefly:
- **Instruction files should stay short.** They should also hold only what isn't obvious. Vendors set limits: Claude Code asks for under 200 lines, Cursor for under 500 lines a rule, and Copilot's onboarding prompt for about 2 pages. Content needed only sometimes goes in files loaded on demand. One 2026 study found that context files didn't raise task success and added over 20% to cost. Another found they were associated with lower runtime and fewer tokens. Both suggest keeping the files minimal.
- **What keeps docs current is changing them with the change, and having an owner.** Dates are weaker. Google says to change docs in the same change as the code, keep minimum viable docs and delete dead ones. Google found freshness dates helped only when tied to an owner. A git "last modified" date proves nothing, because a typo fix moves it. I found no solid evidence either way on whether reminders cause fatigue.
- **Checks that a change skipped its docs work best as warnings, with a way out.** Danger's tutorial warns rather than fails, because there are legitimate reasons to skip. Skip labels caused false failures in CPython. The closest precedent to a doc map is an agent-run drift check guided by a table that maps source folders to doc pages. That table caught indirect drift that path filters missed, but "the mapping table … can drift itself".
- **Data tools treat "documented" as checkable for each named thing.** Every model and column has a description (dbt, dbt-checkpoint). Metric definitions have one source in git (MetricFlow). Coverage starts as a warning, and the important layer is fixed first (dbt-project-evaluator).

## Decision
**New core pattern `P-docs`.** Every project, code or not, keeps a **doc map**. It lists each kind of explanation the project needs, where that explanation lives, and when it needs checking. The plugin ships the pattern, a template, the interview step and the wrap step that reads the map. The rows belong to the project.

1. **Where the map lives:** its own file, at new key `paths.doc_map` (default `docs/doc-map.md`; this extends ADR 0017). The instructions file links to it in one line under "save as you go" and never copies it. *Why:* the map is reference material, needed when writing an explanation and at wrap. Instruction files should hold only what's needed every session.
2. **Format:** a Markdown table with three columns: **Kind** (what needs explaining) · **Home** (a path, a folder or a pattern such as "a README in each module folder") · **Check when** (the files or events whose change means "check this", in plain words or globs). Two optional columns:
   - **Checked by:** a command, test or hook that enforces the row. It's information only. Commands still run as gates.
   - **Owner:** suggested when `project.team` isn't `solo`.

   *Why:* the trigger column is what a per-change check needs, and owners are the strongest freshness signal the research found. A solo project's owner is always the same person, so the column would be noise there.
3. **Stale, and when it's checked:**
   - **Main check:** the wrap's consistency pass reads the map. For each changed file, it finds the rows that apply, and then asks: was that home updated, or is it still true? The agent judges with each row's trigger column as a guide, not a strict glob match, because indirect drift is the case path filters miss.
   - **Misses are reported, not blocking.** The user fixes the doc or says why it isn't needed, and the PR body records the reason.
   - **The map is checked too:** a home that no longer exists, or a new doc that no row covers.
   - **No per-home review dates:** they nag, and git dates mean nothing.
   - **Slower check:** one pass over the whole map when a milestone closes, part of `P-milestones`' close. Projects without milestones get no slow pass. This replaces the stale-doc audit in the idea [`pattern-milestone-review.md`](../ideas/pattern-milestone-review.md).
4. **"Easy for an agent to read":** the rules `P-docs` adopts are:
   - plain Markdown with headings
   - one topic per file
   - link, don't copy
   - docs next to what they describe
   - one home for each kind of explanation, so docs don't contradict each other
   - write only what isn't obvious from the code or content
   - delete dead docs rather than keep them

   The map itself is the short index. Each home is linked with a one-line description, as in llms.txt.
5. **The minimum map:** every project starts with four rows:
   - instructions file (working agreements)
   - `now.md` (current state)
   - decision records (why)
   - README (what it is, requirements, how to run or use it)

   Everything else is the interview's suggestion and the user's choice.
6. **The interview:** a short sub-step after the load-bearing principle. It asks: "what will someone, or the agent, need explained later, and where should it live?" It then suggests starter rows by project shape: code, non-code, and data-heavy (a data model, every table and column described next to its definition, and metrics defined in one place from the start). The user decides, the same way step 6 suggests principles. The exact row lists are left to M3.5 PR 4.
7. **Overlap with existing rules:**
   - The README **Requirements** rule, ADRs and `now.md` become rows of the map.
   - Save-as-you-go keeps "write the ADR now" (that rule is about timing) and gains one line: "writing an explanation → put it where the doc map says; if no row fits, add one."
   - Only `wrap` reads the map. `checkpoint` doesn't: it stays cheap, and it writes only `now.md`, decisions and lessons, whose homes are already fixed.

**Tool-neutral.** No new hook. A host that loads folder docs by path, such as nested instruction files or rules scoped to file globs, can make "docs next to what they describe" load on demand. That would be a later host-adapter note, not part of the pattern. An agent-run drift check in CI is out of scope.

## Consequences
- Generated projects gain a file (`docs/doc-map.md`), a config key, one line in the instructions file and an interview sub-step. `retrofit` (M6) should propose a map for projects set up earlier.
- The wrap's consistency pass gets a concrete list to check. It also gets one more thing that can drift: the map, which the pass now checks.
- Reporting rather than blocking means a determined user can skip docs. That's deliberate, because blocking checks create skip-label habits.
- M3.5 PR 3 writes `P-docs`, its guide page, the template, the `paths.doc_map` row in `catalog/config.md`, the wrap step and the milestone-close step. PR 4 settles the suggested rows. PR 5 moves this repo's ad hoc rules into its own map.
- **Watch the hit rate.** For each wrap, count the doc misses it reports and how many led to a real fix. If most reports are dismissed, tighten the rows or the check. If real misses get through, the check is too lenient. M3.5 PR 6 and the next few wraps in this repo give the first reading. Revisit this decision if most reports are dismissed.
- Thin evidence, so it's worth revisiting: whether context files help at all (the two studies disagree), whether reminders work, and whether checks that docs changed reduce staleness or only add noise. No controlled study was found on that last one.

## Sources (fetched 2026-12-01)
- AGENTS.md: https://agents.md/
- Claude Code memory and large codebases: https://code.claude.com/docs/en/memory, https://code.claude.com/docs/en/large-codebases
- Cursor rules: https://cursor.com/docs/rules
- GitHub Copilot repository instructions: https://docs.github.com/en/copilot/how-tos/configure-custom-instructions/add-repository-instructions
- llms.txt: https://llmstxt.org/
- Context-file studies: https://arxiv.org/abs/2602.11988, https://arxiv.org/abs/2601.20404
- Docs as code: https://www.writethedocs.org/guide/docs-as-code/
- Google documentation best practices: https://google.github.io/styleguide/docguide/best_practices.html
- *Software Engineering at Google*, ch. 10: https://abseil.io/resources/swe-book/html/ch10.html
- Review dates that move only on a real re-check: https://docs.optimism.io/op-stack/contribute/curation-policy
- Danger (warn, not fail): https://danger.systems/js/tutorials/node-library
- Skip-label false failures: https://github.com/python/bedevere/issues/457
- Agent-run doc drift check with a mapping table: https://understandingdata.com/posts/doc-drift-detection-ci/
- Outdated code references in READMEs: https://arxiv.org/pdf/2212.01479
- Diátaxis: https://diataxis.fr/start-here/
- ADRs: https://adr.github.io/
- dbt documentation, dbt-checkpoint, dbt-project-evaluator, MetricFlow: https://docs.getdbt.com/docs/build/documentation, https://github.com/dbt-checkpoint/dbt-checkpoint, https://dbt-labs.github.io/dbt-project-evaluator/0.8/rules/documentation, https://docs.getdbt.com/docs/build/about-metricflow
