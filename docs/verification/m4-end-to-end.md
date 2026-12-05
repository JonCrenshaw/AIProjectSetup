# M4 verification: the feedback loop, end to end

*Started 2026-12-04 (M4 PR 7). The first real run of `send-feedback` → `triage-feedback` → `release` on this repo's own feedback log. The rest of PR 7 (milestone close) adds to this file.*

## Send (`send-feedback`, tool path)

- 7 unsent entries counted by `P-feedback`'s rule; a plain grep for `Sent: no` finds 8 (the header's format example). Redaction checklist: no changes needed (the entries were written process-only).
- Posted with `gh issue create --body-file` from `.setup/local/feedback-body.md`, no label: [#44](https://github.com/JonCrenshaw/AIProjectSetup/issues/44), title `Process feedback: 7 entries (0.4.2)`. The body file was deleted after. This is the first run of the PR host's tool path (PR 4 tested only the link).
- Marking sent rewrote the 7 lines under `## Entries` and left the header example as `Sent: no`; the snooze file was deleted.
- Not seen here: whether the form's label applies for someone without triage access. Needs an outside account or the first outside issue.

## Triage (`maintainer/triage-feedback`)

- The tool-made issue showed up unlabeled; the maintainer added `process-feedback` (ADR 0030), and only then was its body read. No blocklist, nothing flagged.
- 7 entries, 4 pattern IDs, one sender. Decisions: P-feedback count bug already done (PRs 4–5); six changes approved (P-milestones ×2, P-docs with ADR 0031, P-start ×3). Drafted on `feat/m4-triage-feedback-44` with the `0.5.0` release citing #44, and split from the rest of PR 7 to keep each PR to one session.

## Milestone close (PR 7 part 2, 2026-12-05)

- **Done-when:** seen in part 1 and merged in #45. #44 was sent from this repo's log by `send-feedback`, triaged by `triage-feedback`, and released as `0.5.0` with a changelog entry citing it.
- **Doc map pass:** a fresh-context subagent went over every row; this session checked each finding against the files before fixing it. Fixed: README status line; ADR 0022's status (0031 amends it); ADR 0020's lists (new ADR 0032: `awk` and six other commands, the `feedback.*`, `context.*` and `paths.feedback` keys, the filled feedback slot); `P-milestones`' config list and the readers in `catalog/config.md`; `P-feedback`'s capabilities; plan §3 (`.setup/local/` is for any host), §10 (`start` offers too; `ask-every-wrap`), §11 (no hook checks `last-reviewed`; it's this repo's fact) and §14 (M4 done); a stale "M4 PR 4" in the issue form. Left as is: no `tests/README.md` (plan §3 describes the folder; not needed twice yet); Claude product names in `catalog/config.md`'s context keys (product names, not tool names; in scope for M7's lint).
- **Hook commands:** with `awk` added to ADR 0032's list, the hook tests passed with `mawk` as `awk` and under `dash` (123 each, Ubuntu).
- **Ideas:** all 8 kept; none at its trigger, and none untouched across several milestones. `pattern-milestone-review` gains evidence: this close ran from memory, and its trigger is met. Decide at M5 planning, with `idea-intake-and-flagging`.
- **Feedback summary:** 2 new entries (P-milestones: the closing PR was too big and split; P-adr: an ADR's lists went stale across later changes). 2 unsent, below the threshold.
- **Also done:** `P-ideas` partial commits (pattern, `P-docs`' ideas row, this repo's doc map); the recovery reader's note on why its summaries are checked (agent file and `start`). Released as `0.5.1`.

## Claude Code behavior checked

| Behavior | What the docs say | Source, date | How sure |
|---|---|---|---|
| `SessionStart` input carries `source` | `startup`, `resume` (`--resume`, `--continue`, `/resume`), `clear`, `compact`, `fork`. A resume or fork with a prior response also carries `seconds_since_last_response` and related fields. | [hooks reference](https://code.claude.com/docs/en/hooks), 2026-12-04 | *(summary)* of the page, not its verbatim table; matches the matcher values in `m0-claude-code.md`. Used by `session-start.sh`'s resume wording. |
| Whether a resumed session keeps its `session_id` | Not stated on the hooks page. | same | Unknown, so the hook doesn't match the session-end record by id. Check the sessions page before relying on it. |
