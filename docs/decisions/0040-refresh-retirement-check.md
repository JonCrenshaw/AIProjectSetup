# 0040. The practices refresh asks, per pattern, whether a host now does its job

- Status: Accepted
- Date: 2026-12-14
- Amends: [0037](0037-practices-refresh-design.md) (what a run checks, and what its record holds)

## Context
Plan §16 lists a risk: the plugin's scaffolding goes stale, or a host ships a built-in that does a pattern's job better. Built-in features tend to overtake hand-built scaffolding, and the field moves fast. The 2026-12-09 review saw it happen once: Claude Code's best-practices page moved "use subagents to protect your context window" to its "What you can stop doing" list, and `P-context` was reworded by hand (finding B). Nothing in ADR 0037's refresh looks for this. It checks that cited claims still hold and reads practice sources for new ideas, but it never asks whether a pattern is still needed.

Options considered:
- **A check in every refresh run** (chosen): the run has already read the release notes and host docs, so the question costs little extra reading.
- **A check at milestone close:** it runs too seldom, and close already has a long list (unused skills, instructions-file size).
- **Leave it to the maintainer to notice:** that is how finding B was caught. It depends on who reads the page.

## Decision
1. **Each refresh run gives every pattern a verdict**: `keep`, `thin` or `retire`. The patterns are those in `catalog/patterns/`, plus the optional ones in plan §5 that have an idea file. The run decides from what it read that run, and searches no further for this check.
2. **Verdicts.** *Keep*: no host feature does the job, or the only evidence is a summary or an inference. *Thin*: a host feature does part of the job. The pattern keeps the rest and points to the feature in its `With host capabilities` section. *Retire*: a host feature does all of it on every host the plugin supports.
3. **One host isn't enough to retire.** Skills are tool-neutral (`AGENTS.md`, second principle). When only one host does the job, the verdict is *thin*, and that host's adapter notes map the pattern to the feature.
4. **Thin and retire are findings.** Each needs a verbatim quote, the pattern's skills and templates, and what a project set up earlier keeps in the meantime. They are always proposals. Retiring a pattern changes user projects, so it takes its own ADR, as `P-milestone-review`'s did (ADR 0034). A retired pattern's ID is never reused.
5. **The record** gains a "Retirement check" section: one line per pattern with its verdict, and the reason for any verdict other than keep.

## Consequences
- Each run's record shows that every pattern was weighed, even when they're all kept. The list stays short: 17 pattern files and four optional patterns with idea files.
- The evidence bar is high on purpose. A false *retire* would take a working step out of users' projects, while a missed one costs only a little overhead until the next run.
- User projects get no check of their own. The plugin retires patterns, and projects receive that through a release and `retrofit`. That is why this rule lives only in the maintainer skill (`AGENTS.md`, "Process decisions scale to the plugin").
- Plan §11 and §16 name the check; `maintainer/refresh-practices/SKILL.md` step 5 runs it.
