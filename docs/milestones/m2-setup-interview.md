# M2: Setup interview

*Status: done 2026-11-30 · started 2026-11-29 · plan: [`plan.md`](../plan.md) §6, §14*

## Goal

A user runs `new-project` in an empty (or nearly empty) folder, answers the discovery interview, and gets a working setup built from the catalog: instructions file, `now.md`, `.setup/config.yml`, and the files for each enabled pattern. The interview ends with a retrospective that lands in `.setup/feedback.md`.

**Done when:** a fresh project is generated from the interview, with feedback captured (plan §14).

## Out of scope

- **Host settings files** (permission allowlist, project-local plugin auto-enable, status line): M3, with the other Claude settings templates. M3 also asks their questions and defines the reserved `permissions` keys (ADR 0017; changed in PR 2 from "M2 records the answers"). This moves two items out of plan §6 step 9.
- **Optional-tier patterns** (`P-design-review`, `P-domain-audit`, `P-milestone-review`, `P-costs`, `P-worktrees`): no pattern files in M2. The interview may mention them by name as "add later" but doesn't generate them. Exception: interview step 4 (where wrong answers would hurt) still drafts correctness principles into the instructions file; the full `P-domain-audit` skill draft waits for its pattern file.
- **Sending feedback, thresholds and snooze:** M4. M2 only writes retrospective entries locally.
- **`retrofit`** for existing projects: M6. `new-project` refuses (or hands over to a plain explanation) when the folder already has an instructions file or `.setup/`.

## PRs

Each PR is sized for one session and goes through a wrap.

| # | Branch | Contents | Done when |
|---|---|---|---|
| 1 | `docs/m2-milestone-plan` | This doc. | Merged. |
| 2 | `feat/m2-config-schema` | Full `.setup/config.yml` schema: a reference page listing every key, type, default and which skill reads it; a commented example. ADR (the config file is read by skills in user projects, so it's a behavior contract). Align the M1 skills' key tables with it. | Every key an M1 skill reads is in the schema with the same default; ADR merged. |
| 3 | `feat/m2-recommended-patterns` | Pattern files for `P-inbox`, `P-milestones`, `P-ideas`, `P-gates`, `P-permissions` in `catalog/patterns/`, plus guide stubs in `docs/patterns/`. Each names its signals, the config keys it reads and the template files it needs. | Every recommended ID has a pattern file and a guide stub; no host tool names in `catalog/`. |
| 4 | `feat/m2-templates` | `catalog/templates/`: instructions file (sections the interview fills), `now.md`, ADR format + decisions README, `feedback.md` header, milestone doc, idea file, inbox `.gitignore` line. Placeholders use one documented syntax. | Each enabled-pattern file the interview generates comes from a template; each template is referenced by its pattern file. |
| 5 | `feat/m2-new-project` | `skills/new-project/SKILL.md`: the 10 interview steps (plan §6), generation from templates, retrospective into `.setup/feedback.md`. Tool-neutral; the instructions-file name and any host shim come from the host adapter (`hosts/claude/notes.md`). | Skill links its patterns and templates; no host tool names in `skills/`. |
| 6 | `test/m2-end-to-end` | Install the plugin locally; run `new-project` in a new empty folder outside this repo; then run `start` → `wrap` on the result; record in `docs/verification/m2-end-to-end.md`; fix what the run shows. | Generated project works with the M1 loop; retrospective entries in `.setup/feedback.md`; M2 marked done in `now.md`. |

Order: 2 → 3 → 4 → 5 → 6. Patterns need the schema to name their keys, templates are referenced by patterns, the skill builds from both, and the test needs everything. PRs 3 and 4 could swap if templates turn out to drive the pattern wording.

## Design notes

- **Config schema:** settled in PR 2: [`catalog/config.md`](../../catalog/config.md), ADR 0017. The two bullets below are the input it started from.
- **Config keys named so far** (from the M1 skills and patterns, with their defaults): `paths.now` (`docs/now.md`), `paths.decisions` (`docs/decisions/`), `paths.inbox` (`notes.txt`), `paths.feedback` (`.setup/feedback.md`), `staleness.recap_after_days` (`14`), `gates` (none), `wrap.merge` (`true`), `wrap.merge_method` (`squash`), `feedback.mode` (`threshold`), `feedback.threshold_entries` (`5`), `feedback.threshold_days` (`30`).
- **Keys M2 is likely to add** (decided in PR 2): `plugin_version`; `patterns` (enabled IDs); `hosts` (which AI tools); `project.kind` (code / non-code) and `project.team` (solo / shared); `paths.milestones`, `paths.ideas`; answers M3 needs for settings files (e.g. `permissions.*`). The bursty time pattern maps onto existing keys (a lower `staleness.recap_after_days`, smaller milestone sizing) rather than a new one, unless PR 2 finds a reason.
- **Absent config still works.** Every skill keeps its defaults, so M1 behavior on a project without `.setup/config.yml` doesn't change.
- **Interview answers vs. config.** Only answers a skill reads later go into `config.yml`. Prose answers (load-bearing principle, authority split, expertise, correctness concerns) go into the instructions file, where the agent reads them every session.
- **Generate, then show.** The skill shows the list of files it will write before writing any, and writes nothing outside the project folder.
- **Retrospective entries** use the `P-feedback` entry format (pattern ID, plugin version, tool, type, process description, suggestion), with pattern ID `new-project` for questions about the interview itself. Settled in PR 5: entries point at one step as `new-project.<step>` (the step number in plan §6), so feedback can name the question.
- **Instructions file name** is a host fact: tool-neutral `AGENTS.md` plus whatever shim the host needs (for Claude, a `CLAUDE.md` that imports it, as this repo does). PR 5 reads this from `hosts/claude/notes.md`; check the docs for the current import behavior before relying on it.

## Log

- 2026-11-29: doc written; maintainer chose recommended-tier patterns only and deferred settings files to M3.
- 2026-11-29: PR 2 config schema (`catalog/config.md`, example, ADR 0017); added setup-record keys, `paths.milestones`, `paths.ideas`; `permissions` reserved for M3.
- 2026-11-29: PR 3 recommended pattern files and guide stubs (`P-inbox`, `P-milestones`, `P-ideas`, `P-gates`, `P-permissions`); `P-permissions` reads no keys until M3 and its template lives in the host adapter; no CI template in M2.
- 2026-11-30: PR 4 templates in `catalog/templates/` with a README (placeholder syntax `{{name}}`, maintainer's choice; no conditionals, non-core pattern snippets go in at `{{pattern_sections}}`). ADR format and decisions README are one template (`decisions-README.md`), since the `adr` skill reads the format from the folder's README. `config.yml` stays a commented example rather than a placeholder template.
- 2026-11-30: small PR between 4 and 5 (`feat/m2-inbox-routes`, maintainer's request): inbox capture by saying "note: …"; `start` and `wrap` share one list of triage homes, adding milestone doc, idea file and plan; `wrap` sorts project lessons from plugin feedback; plan §10 names the project loop and the plugin loop.
- 2026-11-30: PR 5 `skills/new-project/SKILL.md` (10 steps; refuses folders that already have an instructions file or `.setup/`; shows the file list before writing; offers `git init` and, with the user's yes, one setup commit on the main branch so `start` and `wrap` have a base, ADR 0018; creates `.gitkeep` folders for enabled `P-milestones`/`P-ideas`). Retrospective IDs `new-project.<step>`. Claude shim template at `hosts/claude/templates/CLAUDE.md`. Bursty maps to `staleness.recap_after_days: 7`. `P-permissions` can be recorded in `patterns` but writes nothing until M3. Employer or confidential projects default to `feedback.mode: private` (plan §16).
- 2026-11-30: PR 6 end-to-end run on a real new project ([`m2-end-to-end.md`](../verification/m2-end-to-end.md)). Everything worked; fixes from it: setup commit moved after the retrospective; privacy sub-step in step 4; distribution sub-step in step 1 (`{{distribution}}`); host local-only files go in `.gitignore`. Version `0.2.0` and `CHANGELOG.md`. `start` → `wrap` on the generated project waits for its first real session. M2 done.
- 2026-11-30: follow-up PR from the generated project's first `start` → `wrap`: remote question (`project.remote`) and wrap's offer to create the remote, gates offer (ADR 0019), `.gitattributes` template and one for this repo (14 ADRs renormalized to LF). Version `0.3.0`.
