# Changelog

Semantic versioning (plan §13). Installed copies only update when the version changes, so every release bumps `version` in `.claude-plugin/plugin.json`.

## 0.2.0 (2026-11-30)

- **`new-project`**: discovery interview that generates a project's setup from `catalog/templates/`, ending with a retrospective in `.setup/feedback.md` and one setup commit (ADR 0018). Steps 1 and 4 gained the distribution and privacy sub-steps from the first real run (`docs/verification/m2-end-to-end.md`).
- `.setup/config.yml` schema (`catalog/config.md`, ADR 0017); recommended patterns `P-inbox`, `P-milestones`, `P-ideas`, `P-gates`, `P-permissions`; catalog templates.
- `start` and `wrap`: shared inbox triage homes; inbox capture by saying "note: …"; `wrap` sorts project lessons from plugin feedback.
- Claude adapter: `CLAUDE.md` shim template; install, cache and local-only file notes.

## 0.1.0 (2026-11-29)

- Core skills `start`, `checkpoint`, `wrap`, `adr`, `lesson`; core pattern catalog; Claude plugin manifest (`aips`).
