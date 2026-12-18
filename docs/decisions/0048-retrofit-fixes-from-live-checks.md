# 0048. Retrofit fixes from PR 12.5's live checks

- Status: Accepted
- Date: 2026-12-18
- Amends: [0047](0047-retrofit-fixes-and-wrap-waits-for-checks.md) (the choice for a project's own steps; work in flight), [0045](0045-retrofit-baseline-and-found-answers.md) (the baseline), [0046](0046-retrofit-host-settings-and-auto-update.md) (a new settings file on the upgrade path)

## Context
PR 12.5's live checks ran `retrofit` 0.9.0 on two throwaway projects ([record](../verification/m6-retrofit.md#pr-125s-live-checks-retrofit-090-on-two-throwaway-projects)). Both met the done-when, and eight findings came out. The M6 close (maintainer, 2026-12-18) fixed six of them in the skill text, parked one as an idea and dropped the smallest:
1. With "the plugin's" chosen for a section of the instructions file, the added pointer sat above the project's own line, which still named the archived command. The "never reword" rule kept that line, so the file contradicted itself.
2. A command the user kept was never offered the newer host format.
3. The upgrade path offered a new settings file without asking the status-line and auto-update questions the project never answered.
4. Nothing told plugin-written sections of the instructions file from the project's own steps.
5. Set-aside work added one line to an existing `now.md`, which left its active-branch line wrong during the retrofit.
6. Whether a `patterns` list without the core IDs is a gap wasn't said. (This was also an open question from PR 11's trials.)

## Decision
1. The pointer for a replaced section says the steps below it are the project's earlier record and no longer current, and where an archived command went. The project's lines stay unchanged.
2. Only an archived command is left out of step 2.6. One the user keeps, or adds pieces to, can still be offered its format move.
3. On the upgrade path, a new settings file comes with the setup questions the project never answered: the status line, `permissions.auto_enable`, then `permissions.auto_update`. A skipped question takes its default.
4. A section under a template heading that does that section's job, and names none of the project's own commands or checks, is the plugin's, so the baseline compares it. A section that names the project's own commands or checks is theirs, and step 2.5 offers the choice.
5. Set-aside work also sets an existing `now.md`'s active-branch line to the work branch.
6. Core IDs missing from `patterns` aren't a gap, since core patterns are always on (`catalog/config.md`). Retrofit doesn't propose them.
Also: a new `.gitattributes` that sets line endings comes with a note that git may show files as changed. Parked: the retrospective drops the agent's own unclear points ([idea](../ideas/retrospective-agent-points.md)).

## Consequences
Both of a run's ambiguous cases now have a rule, and the upgrade path asks no more than the adopt path would for the same file. Projects need no change for this, so the release is a patch.
