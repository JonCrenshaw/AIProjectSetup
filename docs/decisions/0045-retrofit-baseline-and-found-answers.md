# 0045. `retrofit`: a baseline check on upgrade, and found answers written into `AGENTS.md`

- Status: Accepted; extended by [0046](0046-retrofit-host-settings-and-auto-update.md) (existing host settings files are compared on both paths); amended by [0047](0047-retrofit-fixes-and-wrap-waits-for-checks.md) (a missing settings file is step 4's)
- Date: 2026-12-15

## Context
M6 PR 10 built `retrofit` to [ADR 0044](0044-retrofit-design.md) and tried it on two throwaway projects. Each run was done by a fresh-context agent following the skill text, with simulated answers. Two gaps in the design showed up:

- **The changelog only covers what changed after the recorded version.** On the upgrade path (point 1), `retrofit` reads only the changelog entries after `plugin_version`. The upgrade trial project recorded 0.6.5 but lacked the "save as you go" section and four of the five starter doc map rows. Those gaps came from before 0.6.5, or from a setup made partly by hand, and no entry in range mentioned them. Only the missing feedback-log header surfaced, and only because 0.6.6 happened to mention it. Options: leave such gaps to the adopt path (but that path runs only without `plugin_version`); tell the user to run `new-project`'s checks by hand; or check the project against the current setup on the upgrade path too.
- **Where an answer found outside the instructions file goes.** Point 2 says `retrofit` drafts `new-project`'s answers from the project's files, but not where they end up. The first draft of the skill left found answers where they were. Under the templates' "no answer, no line" rule, that dropped the project's description and its load-bearing principle from the new `AGENTS.md`. Sessions and skills read the instructions file, not every doc, so the principle the plugin is built around would have gone unread. Options: link to the source from `AGENTS.md`; copy the answer into `AGENTS.md`; or leave it where it is.

## Decision
1. **Baseline on the upgrade path.** After the changelog items, `retrofit` checks the project against `new-project` step 10's file list for its enabled patterns and hosts. It looks for missing files and `.gitignore` lines, and for plugin sections of the instructions file that are missing or differ in substance from the current template (a missing rule, not a rewording). It also checks the headers of plugin-written files and the starter doc map rows. Each gap is proposed with its reason ("missing from the current setup" or "differs from the current template"), a changed section as a before and after. The baseline doesn't re-ask the interview. It leaves out files that depend on an answer the project never gave, such as a status line or host settings.
2. **Found answers.** An answer already in the project's instructions file stays there, since every session reads it. An answer found elsewhere (a README, a design doc) is written into `AGENTS.md` as `new-project` would write it, shown in full in the proposal. The source stays as it is. The doc map row for that kind names the source as a second place to check when it changes, so the two don't drift. A template section whose answers all stay in a host-only instructions file keeps its heading, with a one-line pointer to them.

## Consequences
- The upgrade path finds what a project lacks no matter when it was set up, and the changelog's wording matters less: a vague entry no longer means a missed upgrade.
- The baseline's file list is `new-project`'s, so any change to step 10 reaches both skills, as point 2 of ADR 0044 intended.
- A found answer can exist in two places, `AGENTS.md` and its source. This goes against `P-docs`' "link, don't copy". The doc map row naming both is what keeps the wrap's consistency check looking at both; a link alone would leave the answer unread by sessions.
- Amends ADR 0044: its upgrade path (point 1) now includes the baseline, and point 2's drafted answers have a home. Nothing in 0044 is reversed.
