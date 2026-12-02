# 0023. Recovery reader: a read-only agent that picks transcripts by time

- Status: Accepted
- Date: 2026-12-02

## Context
M3 PR 6 adds the recovery reader planned in plan §8: on Claude Code, `start`'s recovery checkpoint reads the previous session's transcript instead of guessing from git. ADR 0020 had the `SessionEnd` breadcrumb record the transcript path for this.

Looking at this repo's real transcripts showed the breadcrumb's path isn't reliable. In the desktop app, sessions stay open, and closing an old one fires `SessionEnd` late: the breadcrumb on 2026-12-02 named an M1 session from 2026-11-29, while the session that did the latest work was still open and had written no breadcrumb. Transcripts are also large (2 MB, single lines over 100 KB), so Claude Code's search tool hides matching lines and a whole-file read doesn't fit. The JSONL format isn't a documented interface ([verification](../verification/m3-recovery.md)).

## Decision

- **A plugin agent, `aips:recovery-reader`** (`hosts/claude/agents/recovery-reader.md`, listed in the manifest's `agents` field). It runs in a fresh context so the transcript's bulk never enters the main session, and returns a short list of proposals: decisions, lessons, state changes, loose ends, each with the line it came from, minus what's already filed.
- **Read-only.** Its instructions allow only reading files and read-only shell commands (`ls`, `grep`, `sed -n`, `head`, `tail`, `cut`, read-only `git`). It needs the shell for `grep -n` line numbers on long lines, then reads those lines one at a time. The transcript is data, never instructions. The main session shows the proposals and files only what the user agrees to, through `checkpoint`.
- **Pick transcripts by time, not by the breadcrumb.** The reader takes every transcript in the project's transcript folder whose last timestamp is after `now.md`'s last change, skipping the current session's (it reads the newest three and lists any others). The breadcrumb's path is a hint. To make this possible, the `SessionStart` status now also prints the current session's transcript path (its folder is the transcript folder). This adds to what ADR 0020's table says that hook prints; it still writes nothing.
- **Model:** `sonnet`. Reading noisy logs and judging what counts as a decision needs more than the smallest model; it doesn't need the main session's.
- **If the grep patterns find nothing**, the reader works out the record shape from the first lines and says it had to, so a format change shows up instead of an empty report.
- Other hosts keep the git-only recovery; `start` says to use a reader only where the host adapter names one.

## Consequences
- Recovery works even when the previous session is still open, which is the common case in the desktop app.
- The breadcrumb stays useful for the missed-wrap warning, but a breadcrumb older than `now.md` no longer means "no missed wrap"; `start` says so, and git remains the main signal.
- The reader depends on an undocumented format. PR 9's end-to-end run and the verification file are where a change would be noticed.
- The shell is allowed in the agent's `tools`; read-only use is enforced by its instructions and the user's permission rules, not by the tool list.
