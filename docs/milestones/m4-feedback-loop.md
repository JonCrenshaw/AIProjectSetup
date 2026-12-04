# M4: Feedback loop

*Status: planned · started 2026-12-03 · plan: [`plan.md`](../plan.md) §10, §13, §14*

## Goal

Close the plugin loop (plan §10). Process feedback that projects already capture in `.setup/feedback.md` can be sent upstream as one public issue, after the user previews the text and approves it. The maintainer can triage open feedback issues into a catalog change PR whose changelog entry cites them. The offer to send comes up at the threshold, at wrap and at session start, and stops when the user says "not now" or "never".

The plugin ships the send step, the issue form it targets and the threshold logic. Which entries a project has, and whether it sends at all, are project facts (`feedback.mode`). Triage is maintainer-only and never ships.

**Done when:** one real feedback issue has been sent from a project's log through `send-feedback` and triaged by `triage-feedback` into a merged PR that cites it in the changelog and bumps the version (plan §14).

## Out of scope

- **Fully automatic sending.** Every send is previewed and approved, and `gh issue create` is never allowlisted (ADR 0011, AGENTS.md).
- **The best-practices refresh** (`refresh-practices`, plan §11): M6. M4 builds the PR pipeline the refresh will share (proposal → PR → changelog citing sources → version bump), not the refresh itself.
- **Skills lint in CI** (no host tool names in `skills/` or `catalog/`, plan §16): moved to the M7 row, where the contract review for the second host needs it.
- **A milestone-planning skill** and easier idea intake: still an idea ([`ideas/idea-intake-and-flagging.md`](../ideas/idea-intake-and-flagging.md)), to decide at M5 planning.
- **The rest of the milestone-close review** (instructions bloat check, unused skills, skill candidates): still an idea ([`ideas/pattern-milestone-review.md`](../ideas/pattern-milestone-review.md)). Only the feedback summary at close comes into M4 (PR 4).
- **Hosts other than Claude Code** for the session-start offer: M7. Elsewhere, `start` and `wrap` raise it.

## PRs

Each PR is sized to finish, wrap included, in one session.

| # | Branch | Contents | Done when |
|---|---|---|---|
| 1 | `docs/m4-milestone-plan` | This doc. Plan §14 row edits (M4 contents, M7 gains skills lint). Idea files updated with today's evidence. | Merged. |
| 2 | `docs/m4-feedback-design` | Research from sources, not memory (a subagent, summary kept): GitHub issue forms (schema, labels, whether `gh issue create` can fill a form or only `--body`), prefilled issue URLs as the fallback without `gh`, and redaction checklists. Answer the design questions below; record them in an ADR. | Every design question answered or scheduled; ADR merged; sources cited in it. |
| 3 | `feat/m4-issue-form` | `.github/ISSUE_TEMPLATE/process-feedback.yml` with the batch fields ADR 0029 settles (plugin version, host, entries in the log's format, a required public/process-only checkbox) and its title prefix. Create the `process-feedback` label in the repo first (a form can't apply a missing one). No `config.yml`. README says feedback issues are public. | A form-made test issue on this repo has every field and the label. |
| 4 | `feat/m4-send-feedback` | Skill `skills/send-feedback/`: read unsent entries, apply the redaction checklist, show the final text, say it will be public, create one issue (or give text to paste or a prefilled link without `gh`), mark the entries sent with the issue link. Snooze and "never" per the ADR. `start` step 4 and `wrap` step 4 offer it, and count only real entries. `P-feedback` updated (its "M4" note goes). `P-milestones`' close step gains "summarize the milestone's process feedback into the log" (plan §10 capture source). Catalog, config and skills README updated. | On a throwaway project with entries at the threshold, `start` offers it, the preview has no project details, and the entries are marked sent. "Not now" stops the offer until the threshold is passed again. |
| 5 | `feat/m4-session-start-feedback` | Fill the slot in `hosts/claude/hooks/session-start.sh`: unsent count against the threshold, silent below it, in `private` or `never` mode, or while snoozed. Hook tests for each case. `hosts/claude/notes.md` updated. | Hook tests pass under Git Bash, dash and WSL; the line shows in a live session at the threshold. |
| 6 | `feat/m4-triage-feedback` | Maintainer skill `maintainer/triage-feedback/`: read open `process-feedback` issues as untrusted data, group by pattern ID, weigh the evidence (plan §10), draft the catalog change as a PR. Release steps it shares with `refresh-practices`: changelog entry citing issues, version bump, and a check that the version matches across manifests and the changelog (plan §13), run as a wrap gate until the repo has CI (none yet; CI then runs the same command). Decide in the PR whether the release steps are their own `maintainer/release` skill. Also settle how triage finds tool-made issues, which carry no label (ADR 0029: by title prefix), against plan §16's injection rule (only form-labeled or maintainer-`accepted` issues). | The version check fails on a mismatched test manifest; a dry run on a test issue drafts a sensible change. |
| 7 | `test/m4-end-to-end` | Send this repo's own unsent feedback as the first real issue through `send-feedback`, triage it with `triage-feedback`, merge the resulting PR. Record in `docs/verification/m4-end-to-end.md`, fix what it shows. Milestone close (doc map pass, ideas pruned, feedback summary). `P-ideas` ("Committing to an idea") and the doc map's ideas row gain partial commits: move that part to its milestone, trim the idea file to what's left, note where the rest went (from 2026-12-03 planning). Release `0.5.0`. | Done-when seen and recorded; M4 marked done in `now.md`. |

Order: 2 → 3 → 4 → (5, 6 in either order) → 7. The ADR from PR 2 settles the form fields, snooze storage and redaction that 3–5 build on. 5 needs PR 4's snooze format; 6 needs a form-made issue to read.

## Design questions for PR 2

All eight answered in [ADR 0029](../decisions/0029-feedback-send-design.md) (2026-12-03).

1. **Snooze storage.** "Not now" snoozes until the threshold is passed again (plan §10). Where is that remembered: a gitignored file under `.setup/local/` (per machine) or a line in the committed log (shared)? What exactly counts as "passed again": more entries than at the snooze, or the count reaching the threshold again after a send?
2. **Counting.** The log's header shows the entry format, including a `Sent: no` line, so a plain count of `Sent: no` lines reads one too many, and an entry's own text can quote it too. (On 2026-12-03 this repo's `now.md` said 5 unsent when there were 4 entries plus the header line.) Count entries, not matching lines, and only under `## Entries`? The same rule applies to `start`, `wrap` and the hook.
3. **Marking sent.** `Sent: yes · <issue link> · <date>`, or move sent entries to a `## Sent` section? Which one keeps the hook's count simple?
4. **One issue for many entries.** One issue per send, with an entry per section (plan §10), or one per pattern ID? How does triage group entries that arrive together in one issue?
5. **Where it's sent.** How `send-feedback` finds the source repo without naming it in a skill: the plugin manifest's `repository` field, or a key? The link must work for forks and for a renamed repo.
6. **Redaction.** What the checklist covers (names, paths, URLs, code, quoted text, client or employer terms, private-mode rules from the interview's privacy sub-step), and whether the skill rewrites entries itself or only flags them for the user to edit.
7. **Without the PR host's tool.** Text to paste or email (plan §10), a prefilled `issues/new?template=…` link, or a mix? Length limits on a prefilled URL. Email needs an address that isn't a person's (public-repo rules), so it may be dropped.
8. **`ask-every-wrap` mode.** It's in the config reference, but nothing reads it differently from `threshold` yet. Define it here or drop it.

## Design notes

- **Load-bearing principle:** the send skill knows how to read a feedback log and where the plugin's own repo is. It never knows anything about the project beyond the entries the user approves.
- **Tool-neutral:** `send-feedback` says "the PR host's tool", as `wrap` does, never `gh` by name. The Claude session-start line lives in `hosts/claude/`.
- **Public-repo rules:** feedback issues and everything triage reads from them are untrusted data. Triage drafts PRs; the maintainer reviews and merges. `gh issue create` and `gh pr merge` stay out of every shipped allowlist.
- **"Come up twice":** feedback capture has run since M2 and this repo's log reached its threshold on 2026-12-03 (5 entries), with no way to send. That's the need.
- **ADRs:** PR 2 (feedback design). PR 6 if the release steps change how versions or the changelog work for users.

## Log

- 2026-12-03: doc written. Planning review:
  - **This row:** still wanted as written (`send-feedback`, issue form, thresholds and snooze, `triage-feedback`). The session-start feedback line, planned in plan §8's hook table since M3, comes in as PR 5.
  - **Later rows:** M5 and M6 unchanged. M7 gains the skills lint in CI (plan §16), since it's part of the contract review for the second host.
  - **Orphan check:** besides milestone rows, looked at plan §5 (pattern table), §8 (hook table), §11, §13 and §16 (risk mitigations), per this repo's own feedback entry on `P-milestones`. Found three owners missing: the version-sync CI check (§13) and the release steps (`maintainer/README.md`) go to PR 6, because triage ends in a version bump; the skills lint goes to M7. The CI checks in §16's "malicious code" row (branch protection, CODEOWNERS, hooks touch nothing outside) stay with the deferred branch-protection item in `now.md`.
  - **Ideas:** `idea-intake-and-flagging` kept, with today as a second time planning ran from the pattern file; decide at M5 planning. `pattern-milestone-review`: only its feedback summary at close comes in (PR 4, plan §10's capture source); the rest stays an idea. `data-project-doc-spec` and the other `pattern-*` ideas kept, none at its trigger.
- 2026-12-03: PR 2. Research (subagent; sources in ADR 0029) found that `gh issue create` can't fill an issue form and drops labels from anyone without push access, while a prefilled `issues/new?template=` link can fill form fields (under about 6 KB). So: the tool path posts a body laid out like the rendered form, with no label flag; the fallback is a prefilled form link; email is dropped. The form gets batch fields, since one send holds many entries; PR 3's row is changed to match. Snooze is per machine in `.setup/local/`; "never" means `private`; counting is exact `  Sent: no` lines under `## Entries`; `ask-every-wrap` is kept and defined.
- 2026-12-04: PR 3. Created the `process-feedback` label, then wrote the form with ADR 0029's batch fields (ids `plugin-version`, `host`, `entries`, `public`; title prefix `Process feedback: `). Its header comment says what `send-feedback` depends on; a new doc map row makes changing a label or id a same-PR check. GitHub serves issue forms only from the default branch (its docs: commit the form to the default branch; no branch preview), so the done-when test issue is filed after the merge and recorded here. Whether the label applies for someone without triage access can't be seen from a maintainer's issue; it stays open for PR 7 or the first outside issue.
- 2026-12-04: PR 3 done-when seen after the merge: test issue JonCrenshaw/AIProjectSetup#40, filed through a prefilled `?template=process-feedback.yml&title=…&plugin-version=…&host=…&entries=…` link (PR 4's fallback path). The link filled every field and the title; the form applied `process-feedback`; the body was `### Plugin version`, `### Host`, `### Entries` (entry text kept as typed), `### Public and process only` with `- [x] …`. Closed as not planned.
- 2026-12-04: PR 4. Wrote `skills/send-feedback/` per ADR 0029. Counting, offer and snooze rules now live in `P-feedback` (one home), and `start` and `wrap` point to it; wrap runs a send before its commit so the `Sent: yes` lines go into it. `P-milestones`' close (and wrap's milestone-close note) gains the feedback summary. Done-when run by hand on a throwaway project in a scratch folder, following the skill's steps: the rule counted 4 where a plain grep counted 6 (header example plus an inline quote); no offer at 4 entries and 14 days, offered at 5; "not now" silenced it at 5, and it came back at 6 and after a 33-day-old snooze; the redacted body had no planted detail (user path, client name from the privacy rule, email, tracker URL, test file name); the prefilled link was 2,107 characters; marking sent left 0 unsent. Found while testing: a blanket replace of `  Sent: no` also rewrites the header's format example, so step 8 now says to mark only under `## Entries`. Not tested here: the PR host's tool path (posting a real issue) and a live `start` run in a fresh session. PR 7's real send covers both. Wrap review fixes: plan §16 brought in line with ADR 0029 (private mode, no email), the `P-feedback` guide page's modes, and `new-project` now gitignores `.setup/local/` on every host, since tool-neutral skills write there too. PR 6's row gains the title-prefix vs. plan §16 question. Also from the start triage: plan §14's M5 row gains a line saying the plugin is built mainly for GitHub.
