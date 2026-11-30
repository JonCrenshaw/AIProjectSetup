# Changelog

Semantic versioning (plan §13). Installed copies only update when the version changes, so every release bumps `version` in `.claude-plugin/plugin.json`.

## 0.3.0 (2026-11-30)

- **`new-project`** asks where the repository will live (`project.remote`: local, private or public) and writes a `.gitattributes` that keeps LF line endings on every OS.
- **`wrap`** offers to create a missing remote with the recorded visibility, and to add an evident check command to an empty `gates`; both only with the user's yes (ADR 0019). Every wrap now ends with the next step and a recommendation to continue in this session or start a fresh one.
- From the first `start` → `wrap` on a generated project (`docs/verification/m2-end-to-end.md`).

## 0.2.0 (2026-11-30)

- **`new-project`**: discovery interview that generates a project's setup from `catalog/templates/`, ending with a retrospective in `.setup/feedback.md` and one setup commit (ADR 0018). Steps 1 and 4 gained the distribution and privacy sub-steps from the first real run (`docs/verification/m2-end-to-end.md`).
- `.setup/config.yml` schema (`catalog/config.md`, ADR 0017); recommended patterns `P-inbox`, `P-milestones`, `P-ideas`, `P-gates`, `P-permissions`; catalog templates.
- `start` and `wrap`: shared inbox triage homes; inbox capture by saying "note: …"; `wrap` sorts project lessons from plugin feedback.
- Claude adapter: `CLAUDE.md` shim template; install, cache and local-only file notes.

## 0.1.0 (2026-11-29)

- Core skills `start`, `checkpoint`, `wrap`, `adr`, `lesson`; core pattern catalog; Claude plugin manifest (`aips`).
