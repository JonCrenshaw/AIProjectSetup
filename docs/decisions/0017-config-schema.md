# 0017. `.setup/config.yml` schema

- Status: Accepted
- Date: 2026-11-29

## Context
The M1 skills read project facts from `.setup/config.yml` (paths, staleness, gates, wrap and feedback settings), but the keys were only listed piecemeal in each skill and pattern, and `start` was missing `feedback.threshold_days`. M2's `new-project` writes this file into user projects, so its keys and defaults become a contract: changing one later changes behavior in projects already set up.

Options considered for where the schema lives: in each skill only (drifts, no single list), a guide page in `docs/` (doesn't ship with the plugin's working files), or a reference page in `catalog/` next to the patterns. Options for scope: document only the existing keys, add the setup-record keys M2 needs, or also define the permission answers for M3's settings files now.

## Decision
- The schema reference is [`catalog/config.md`](../../catalog/config.md); a commented example is `catalog/templates/config.yml`. Skill key tables and pattern `config:` lists must match it.
- Every key is optional and has a default; no file means all defaults, so M1 behavior on projects without a config is unchanged. Unknown keys are ignored (forward compatibility). A wrong type or unreadable file is reported in one line and the defaults are used; skills never rewrite the file without the user's yes.
- Keys added now: `plugin_version`, `patterns`, `hosts`, `project.kind` (`code`), `project.team` (`solo`), `paths.milestones` (`docs/milestones/`), `paths.ideas` (`docs/ideas/`).
- A bursty time pattern gets no key: it maps to a lower `staleness.recap_after_days` and smaller milestones.
- `permissions` is reserved; M3 defines its keys together with the settings files that read them. M2's interview doesn't ask those questions.

## Consequences
- One page to check when a skill or pattern needs a fact; drift between skills is a consistency-pass finding.
- Renaming or removing a key, or changing a default, needs an ADR.
- The settings-file answers move fully to M3 (the M2 milestone doc had M2 record them); M3's interview additions or a settings skill will ask them.
- `plugin_version` and `patterns` have no reader until `retrofit` (M6); they're cheap to write now and impossible to recover later.
