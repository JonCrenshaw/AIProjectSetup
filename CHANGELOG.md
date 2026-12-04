# Changelog

Semantic versioning (plan §13). Installed copies only update when the version changes, so every release bumps `version` in `.claude-plugin/plugin.json`.

## 0.4.2 (2026-12-03)

- **Context nudge reads the model from the transcript** (the last real assistant message), then from the session-start record. The desktop app's `SessionStart` input has no `model`, so 0.4.1's fix didn't reach it; in an Opus 5.5 session there the flags now come near 240k and 360k, not 120k (ADR 0028).

## 0.4.1 (2026-12-03)

- **Context nudge measures against where compaction starts**, not a fixed 200k window: the model recorded at session start (near 400k for models with a native 1M window, else 200k), or `CLAUDE_CODE_AUTO_COMPACT_WINDOW`; `context.window` still overrides. Flags read "N% of the way to automatic compaction" (ADR 0027). In a 1M session the 60% flag no longer comes at about 120k.

## 0.4.0 (2026-12-03)

- **Claude hooks** (ADR 0020; quiet in projects without `.setup/config.yml`): a short status at session start; a session-end record in `.setup/local/breadcrumb.json`; summary instructions and a git snapshot before compaction, and `now.md` plus the active milestone reloaded after it; a merge guard that blocks `gh pr merge` (from the Bash or PowerShell tool) until `now.md` has changed on the branch.
- **Missed-wrap recovery:** the `aips:recovery-reader` agent reads the transcripts written since `now.md` last changed and proposes what to file; `start` uses it on Claude (ADR 0023).
- **Context nudge:** offers a checkpoint and a fresh session at `context.nudge_at` (60%) and `context.urgent_at` (90%), from the status line's record or, where no status line runs (the desktop app), the session transcript over `context.window` (ADR 0025, 0026).
- **Claude settings templates:** `new-project` writes `.claude/settings.json` (allowlist without outward-facing commands, plugin auto-enable, status line) and `statusline.sh`; `permissions` keys in `.setup/config.yml` (ADR 0024).
- Documentation standard: a doc map, as core pattern `P-docs` (ADR 0022), and three states for future work (ADR 0021).
- From the live end-to-end run (`docs/verification/m3-end-to-end.md`): the merge guard's PowerShell coverage, the nudge's transcript fallback, and a line-ending check in the hook tests.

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
