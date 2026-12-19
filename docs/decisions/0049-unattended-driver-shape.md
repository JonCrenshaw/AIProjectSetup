# 0049. Unattended runs: a fresh headless session per loop, driven by a script

- Status: Accepted
- Date: 2026-12-19

## Context
M8 hands a project to an agent for hours with one brief ([milestone](../milestones/m8-unattended-runs.md)). Something has to run start → work → wrap again and again with no one at the keyboard, and decide when to stop. The options, from the docs (milestone design notes, Q1) and PR 1's three loops ([record](../verification/m8-trial-runs.md)):

1. **One session kept going by a Stop hook.** Its continuations are capped at eight in a row by default (`CLAUDE_CODE_STOP_HOOK_BLOCK_CAP`), and one context carries every item.
2. **`/loop` or desktop scheduled tasks.** They fire only while the desktop app is open and idle.
3. **Cloud routines.** Each starts from a fresh clone on `claude/` branches, at most hourly; fine for the practices refresh (ADR 0037), too coarse and too far from the user's machine for a night of loops.
4. **`/goal` in one `-p` session** ([goal](https://code.claude.com/docs/en/goal)). It works headless. After each turn a small model judges the condition from the conversation only ("doesn't run commands or read files independently"), its tokens billed on top. No harness cap on turns or time; a bound written into the condition is judged by the model, not enforced. One context grows across every item, and the goal clears on an overflow compaction can't clear. At a usage limit it pauses, and resumes only if the session waits for the reset, which a `-p` run doesn't.
5. **A desktop session as driver**, starting each headless run itself. It spends its own usage and context, can't read the account's usage either, and waits out a limit only three times in a row and only while the app stays open.
6. **A fresh `claude -p` per loop, started by a shell script.** PR 1 ran three such loops: `/aips:start <brief>` as the prompt loaded the skill, each loop picked up from `now.md` and git, and each ended with a JSON result (`is_error`, cost, turns).

## Decision
A run is a series of loops, each a **fresh headless session** (`claude -p "/aips:start <brief>"`, never `--bare`, which skips plugins and hooks), started by a **POSIX sh driver** under `hosts/claude/` (PR 4) that the user starts from a terminal. One loop takes one item: a PR-table row, or the next part of one.

- **State passes through files and git, never the conversation:** `now.md`, the work branch, the questions file and the loop's morning-report entry. A loop that dies leaves its saved work on its branch, and the next loop's `start` picks it up the way it recovers a missed wrap.
- **The driver decides when to stop**, between loops, from the stop conditions ([0053](0053-unattended-items-and-stops.md)) and each loop's JSON result. The model never judges whether the run is done.
- **`/goal` is not the driver.** Its stop is a model's reading of the conversation, its bound isn't enforced, and its context spans items. A brief may still use it inside a loop if that ever helps; nothing in M8 does.

## Consequences
- Every loop pays a cold start: re-reading the instructions file, `now.md` and the milestone (PR 1's loops took 15–19 turns, about $1 each, estimated). In exchange, no loop inherits another's context or compaction, and a crash costs one loop's unsaved work.
- The driver spends no model usage, needs no app open, and reacts to a usage limit by waiting and starting a fresh loop (PR 4), since nothing depends on resuming the cut-off session.
- The host contract gains one capability, named by what it does: start a fresh non-interactive session with a prompt, a settings file and caps, and read whether it failed and what it cost. M7 checks it against Codex.
- The machine must stay on and awake for the run. On Windows the driver needs a POSIX shell (Git Bash, as the hooks already do).
- The user still works in the app before and after the run: a setup session starts the driver and a review session closes the run out ([0050](0050-unattended-run-lifecycle.md)).
- Skills must work with no one to ask; which asks a brief answers is [0051](0051-unattended-authority.md)'s, and how unattended mode changes each skill is PR 3's.
