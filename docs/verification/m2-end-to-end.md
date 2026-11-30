# M2 end-to-end test

*Run 2026-11-30 with the Claude desktop app (Code tab, Windows). Plugin `aips` 0.1.0, loaded in place from this repo through the local `aips` marketplace.*

## Setup

A real new project rather than a throwaway: an empty folder outside this repo whose only content was a `.claude/settings.local.json` turning on `aips@aips`. There was no `claude plugin install` for that folder, and the CLI wasn't on PATH. The cached `0.1.0` copy predates `new-project`, yet the skill was listed. That matches the docs: a relative-path plugin from a local-directory marketplace loads in place (see `hosts/claude/notes.md`).

The maintainer answered the interview as they would for real. The project is confidential, so the details stay out of this doc.

## Results

| Step | Result |
|---|---|
| Skill discovery | ✅ `/aips:` listed all six skills, including `new-project`. |
| Folder check | ✅ Only `.claude/settings.local.json` was present, so it went ahead. |
| 1 Basics → 6 Principle | ✅ One step at a time, with a suggested answer at each step. Step 4 proposed six correctness principles and the user edited three. Step 6 offered three candidate principles; the user merged two and turned the third into a convention. |
| 7 Patterns | ✅ Proposed on/off with reasons: inbox, milestones and ideas on; gates off (no commands yet); `P-permissions` recorded only, as designed. Optional patterns named as "later" (`P-domain-audit` for a source-check pass). |
| 8 Feedback | ✅ Asked whether the project is confidential, and the user chose `private`. |
| 9 Generate | ✅ Showed the file list (9 files) with conventions read back, then wrote them only after the yes. No `{{` left; `AGENTS.md` is 68 lines. It added `docs/ideas/.gitkeep`, a milestone link in `now.md`, and milestone-style branch names. `.setup/config.yml` holds the setup record plus only the keys that differ from the defaults. |
| 9.5 Setup commit | ✅ `git init -b main` and one local commit, both after the user's yes, with nothing pushed (ADR 0018). |
| 10 Retrospective | ✅ Two `missing` entries logged as `new-project.4` and `new-project.1` in the entry format, process only. |
| `start` → `wrap` on the result | Not yet run. It happens in the project's first real working session (the M1 loop itself was verified in `m1-end-to-end.md`). |

## Fixed in this PR (from the run)

- **Retrospective after the commit.** The setup commit came before step 10, so the retrospective left `.setup/feedback.md` uncommitted, and the first `start` would flag that as unwrapped work. The setup commit now happens after the retrospective.
- **Sensitive information** (retrospective, step 4). Privileged material only came up as a side note, and its handling (folder, gitignore, marking) was improvised during conventions. Step 4 now has a privacy sub-step that runs when the answers suggest confidential material, and it generates the gitignore lines and rules.
- **End format and distribution** (retrospective, step 1). The interview asked "code or not", not how the output reaches people. Step 1 now asks about end format, channels and access for public-facing work. "Defer" is allowed, and the open options get recorded in a new `{{distribution}}` line in `AGENTS.md`.
- **Host local settings.** The run gitignored `.claude/settings.local.json` on its own initiative. That's now a host fact in the adapter, and the skill reads it from there.

## Notes

- **Private-mode feedback never travels.** `private` is right for a confidential project, but it means the maintainer's own feedback from such a project reaches this repo only if they carry it over by hand, as happened here. M4's `send-feedback` should offer a local export for private mode (plan §16 already calls it "exports a local file").
- **Versioning.** Users who installed from GitHub stay on the cached copy until `version` changes. This PR bumps to `0.2.0` and starts `CHANGELOG.md` (plan §13).
