# M3 end-to-end test

*Run 2026-12-02 with the Claude desktop app (Code tab, Windows, Opus 5.5). Plugin `aips` 0.3.0 plus the unreleased M3 hooks, loaded from this repo.*

Goal (M3 PR 9): see each M3 piece run live. M3 is done when missed-wrap recovery is demonstrated and the merge guard blocks as designed (plan §14).

## Setup

- **This repo** (dogfooding): the plugin is enabled for the folder in an untracked `.claude/settings.local.json`. For the test, the same file got the template's `statusLine`, `.claude/statusline.sh` was copied from the template, and `.setup/config.yml` temporarily set `context.nudge_at: 5`, `urgent_at: 8`.
- **A throwaway project** (`greeter`, in the session's scratchpad, deleted after): git repo with `AGENTS.md`, the `CLAUDE.md` shim, `docs/now.md`, `.setup/config.yml`, and `.claude/settings.json` plus `statusline.sh` copied unchanged from `hosts/claude/templates/`, the files `new-project` writes. The maintainer opened sessions there in the desktop app.

## Results

| Check | Result |
|---|---|
| Plugin loading | ✅ A `directory` marketplace loads from the source folder, not the cache: skill base paths were under `D:\Git\ClaudeProjectSetup`, and `aips:recovery-reader` (PR 6, not in any cached version) was listed as an agent. In the throwaway project, the template's `extraKnownMarketplaces` (GitHub source, same name `aips`) didn't override the user-level directory marketplace and caused no prompt. |
| `SessionStart` status | ✅ In all three throwaway sessions, with the right counts: "3 uncommitted file(s) · now.md changed and not yet committed" after session A. |
| Merge guard (Bash) | ✅ `gh pr merge --squash` on this branch, before the wrap, was blocked: "docs/now.md has no committed change on 'test/m3-end-to-end' since it left 'main'". |
| Merge guard (PowerShell) | ❌ Gap. On Windows the PowerShell tool is on by default ([tools reference](https://code.claude.com/docs/en/tools-reference.md)), and the guard's matcher was `Bash` only, so a merge through that tool wasn't checked. A live try was refused by the auto-mode classifier, so this comes from the docs and the config, not a run. Fixed below. |
| Missed wrap, save-as-you-go case | ✅ Session A built `--name`, wrote ADR 0001 and updated `now.md` (uncommitted), then asked about wrapping and got no answer. Session B's `start` correctly found nothing to recover. |
| Missed wrap, recovery | ✅ With session A's `now.md` edit undone (as if it hadn't saved), session C's `start` flagged the uncommitted work, offered the recovery checkpoint, and ran `aips:recovery-reader` as a plugin agent. It read both earlier transcripts, said B only read state, proposed the decision (already an ADR, needs committing), the `now.md` state change and next step, the unanswered wrap as a loose end, and no lessons. It also noticed that the `now.md` edit A reported was missing. |
| `SessionEnd` breadcrumb | ⚠️ Not written when a desktop app session was closed or archived; none appeared in the throwaway project. Recovery didn't need it (ADR 0023 picks transcripts by time). `/clear` did write it in PR 3. |
| Status line | ❌ Never ran in the desktop app: no status line shown, and no `.setup/local/context.json` in either project, across three new sessions and many turns here. The same command run by hand prints `Opus · context 12%` and writes the record. The docs don't say whether the desktop app runs status lines. |
| Context nudge | ❌ Couldn't fire in the desktop app, since it read only the status line's record. Fixed below. ✅ After the fix (test thresholds 5% and 8%, `context.window: 1000000`), the next prompt here got the urgent nudge from the transcript alone: "context is 15% full (past the 8% mark)", reached Claude as a `UserPromptSubmit` hook result and was saved in the transcript file as a `hook_success` attachment (ADR 0025 expected no transcript entry, from the docs), with `.setup/local/nudge.json` at level 2. Claude passed it on to the user. |
| Compaction | ✅ A manual `/compact` here: `PreCompact` printed its summary instructions and the git snapshot (branch, 9 uncommitted files, last 3 commits), and the summary followed them (task and next step first, unfiled items marked). `SessionStart` `compact` then put `docs/now.md` and the milestone doc back in the context, the milestone cut at the hook output limit with a pointer to read the rest. Usage fell from about 150k to about 91k tokens (9% of 1M), still above the 8% test mark, so the nudge correctly stayed silent at level 2; the fall-and-climb re-arm is covered by the hook tests, not seen live. |

## Fixed from the run

- **Merge guard covers the PowerShell tool.** `hooks.json` matches `Bash|PowerShell`, with a second handler `if: "PowerShell(gh pr merge *)"` (the docs say one `if` rule names one tool). The input has the same `tool_input.command`. New tests: a PowerShell-style command (`Set-Location $env:TEMP; & gh.exe pr merge --squash`) is blocked, and `hooks.json` has both handlers.
- **Context nudge reads the transcript where no status line runs** (ADR 0026, maintainer's choice). Without a status line record for the session, `context-nudge.sh` sums the last assistant message's `input_tokens`, `cache_creation_input_tokens` and `cache_read_input_tokens` from `transcript_path`, over the new `context.window` key (default 200000, raised to 1000000 once usage passes it). The transcript gives no window size: the message model ID was `claude-opus-5-5` in a 1M session. New tests found the hook also failed to save its level when no status line had created `.setup/local/`; it now creates it. A CRLF copy of the test runner broke dash, so a test now checks hook, template and test files are LF. 85 hook tests (Git Bash, dash, WSL Ubuntu).
