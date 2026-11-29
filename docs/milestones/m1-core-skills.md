# M1: Core skills + Claude manifest

*Status: done 2026-11-29 · started 2026-11-29 · plan: [`plan.md`](../plan.md) §14*

## Goal

The plugin installs locally in Claude Code and the core session loop (start → checkpoint → wrap) works end to end on a throwaway project.

**Done when:** installs locally; works end to end on a throwaway project (plan §14).

## Out of scope

- The setup interview (`new-project`), templates, `.setup/config.yml` generation: M2. M1 skills must work when `.setup/config.yml` doesn't exist and fall back to defaults.
- Hooks, recovery wrap automation, status line, settings templates: M3. The manifest points at an empty hooks file so M3 only fills it in.
- `send-feedback` and thresholds: M4. M1's `wrap` only *captures* feedback locally.
- Full guide pages: M5. M1 adds stub pages so skills and patterns have something to link to.

## PRs

Each PR is sized for one session and goes through a wrap.

| # | Branch | Contents | Done when |
|---|---|---|---|
| 1 | `docs/m1-milestone-plan` | This doc. | Merged. |
| 2 | `feat/m1-pattern-catalog` | Pattern file format (`catalog/patterns/README.md`); the 11 core patterns from plan §5 (`P-instructions`, `P-principle`, `P-authority`, `P-now`, `P-start`, `P-capture`, `P-wrap`, `P-adr`, `P-lessons`, `P-context`, `P-feedback`); a stub guide page per pattern in `docs/patterns/`. | Every core ID has a pattern file and a guide stub; no host tool names in `catalog/`. |
| 3 | `feat/m1-core-skills` | `skills/{start,checkpoint,wrap,adr,lesson}/SKILL.md`, written against `hosts/CONTRACT.md` capabilities and the pattern files. | Each skill links its pattern(s); no host tool names in `skills/`. |
| 4 | `feat/m1-claude-manifest` | Root `.claude-plugin/plugin.json` and `marketplace.json`; `hooks` → `./hosts/claude/hooks/hooks.json` (empty until M3). Docs say `agents` takes `.md` file paths, not a directory (contradicts ADR 0015), so list agent files there once they exist (none in M1). ADR for the shorter plugin ID that also corrects 0015; `hosts/claude/notes.md` with the Claude answers to the contract (moved out of plan §7–8); README install section. | `claude plugin validate` passes. |
| 5 | `test/m1-end-to-end` | Install the plugin locally; run start → checkpoint → wrap on a throwaway git project outside this repo; record results in `docs/verification/m1-end-to-end.md`; fix what the run shows. | The loop works; M1 marked done in `now.md`. |

PRs 2 → 3 → 4 → 5 run in order: skills cite patterns, the manifest needs the skills to exist, and the test needs everything.

## Design notes

- **Skills read project facts from project files** (load-bearing principle). Where a skill needs a project-specific value (gates, where `now.md` lives, feedback preference) it reads `.setup/config.yml` if present, else uses the documented default. M2 defines the config file fully; M1 skills name only the keys they read.
- **Defaults when nothing is configured:** `now.md` at `docs/now.md`; ADRs in `docs/decisions/`; inbox at `notes.txt`; feedback log at `.setup/feedback.md`; no gates.
- **Wrap on a project without a remote or `gh`:** stop after the commit and say which steps were skipped. The throwaway test exercises this path; the PR/merge path is exercised by this repo's own wraps.
- **Plugin ID:** decided in PR 4 (ADR). Working choice: `aips`.

## Log

- 2026-11-29: doc written; plugin ID `aips` chosen by the maintainer (ADR in PR 4).
- 2026-11-29: PR 2 merged (pattern format + 11 core patterns + guide stubs).
- 2026-11-29: PR 3 merged (five skills).
- 2026-11-29: PR 4 merged (manifest, ADR 0016; `agents` takes files, not a directory).
- 2026-11-29: PR 5: installed locally; start → checkpoint → wrap worked on a throwaway project; skill wording fixed from the run ([`verification/m1-end-to-end.md`](../verification/m1-end-to-end.md)). M1 done.
