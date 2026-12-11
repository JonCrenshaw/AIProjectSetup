# 0029. How process feedback is counted, snoozed and sent

- Status: Accepted; partly superseded by 0030 (who adds the label to a tool-made issue, and when triage reads it); amended by 0039 (the `outdated` type, its `Source` line, and the public source link `send-feedback` keeps)
- Date: 2026-12-03

## Context
M4 adds `send-feedback`, an issue form, a session-start offer and `triage-feedback` (plan §10, ADRs 0011 and 0014). The M4 doc ([`milestones/m4-feedback-loop.md`](../milestones/m4-feedback-loop.md)) left eight design questions for PR 2. Research on 2026-12-03 (sources below) changed some of the plan's assumptions:

- **`gh issue create` can't fill an issue form.** It has no flag for form fields, and `--template` only works with Markdown templates; YAML forms aren't seen at all (cli/cli #5865, open) [S5][S6]. An issue created through the API or `gh` gets only the labels passed with it, and labels from anyone without push access are silently dropped [S7].
- **A prefilled link can fill a form.** `issues/new?template=<file>&<field id>=<value>` fills text fields, and the person still submits it themselves [S2][S8]. A `labels=` parameter needs the right permission, and without it the docs suggest the whole link fails with a 404 [S8]. A URL that is too long gets a 414. GitHub gives no number; around 8 KB is reported, so 6 KB is a safe maximum [S8][S9].
- **Form labels must already exist** in the repo, or they aren't applied [S1]. Issue forms are still a public preview [S1].
- **A rendered form** is a `### <Label>` heading per field followed by its value, with `_No response_` for an empty field [S4].
- **Redaction** in comparable tools is either automatic keyword scrubbing (Sentry [S12]) or a preview the user edits (VS Code's issue reporter [S13]). OWASP's "exclude" list covers credentials, source code, internal names and addresses, personal data, and commercially sensitive information [S11]. Text posted by mistake stays in a comment's edit history until someone removes it [S14]. Agent-drafted public bug reports have leaked organization names, repository URLs and paths before [S15].
- **Renamed or transferred repos** redirect old web links [S16][S17], but `gh` can fail on the old name [S20].

## Decision

**1. Snooze ("not now").** Stored per machine in `.setup/local/feedback.json` (gitignored): `{"snoozed": "<date>", "unsent": <count at snooze>}`. A snooze is one person's choice, not a project fact, and it shouldn't create commits. It ends when the unsent count rises above the stored count (a new entry), or `feedback.threshold_days` after the snooze. Without that second rule, a log that meets the threshold only by age would stay silent forever. A send clears the file. **"Never"** sets `feedback.mode: private` in config, with the user's yes. Entries are still logged but never offered. Use `never` only when the user wants no logging at all. No new key.

**2. Counting.** An unsent entry is a line that is exactly `  Sent: no` (two-space indent, nothing after it) **after the `## Entries` heading**. The format example in the header sits above that heading, and an entry's own text can only quote the phrase inline, so neither is counted. The oldest unsent entry's date is the `- YYYY-MM-DD ·` line that opens its entry. `start`, `wrap` and the session-start hook all use this one rule. It is easy to write in `awk`.

**3. Marking sent.** Done in place: `  Sent: yes · <issue link> · <date>`. Entries stay in date order, nothing moves, and the counting rule needs no change.

**4. One issue per send.** Each send creates one issue holding all the approved entries, each in the log's own entry format, so they arrive in one block. Triage splits them on each entry's `- YYYY-MM-DD · P-<id> ·` line and groups by pattern ID across issues. One issue per pattern ID would make the user approve several public posts for one send.

**5. Where it's sent.** The `repository` URL in the plugin's manifest. Wrap already reads the plugin version from the manifest. A fork that edits its manifest sends to itself, and an unedited fork sends upstream, which is right in both cases. A rename is handled by updating the manifest in the same change, since `gh` can fail on an old name. No config key: the need hasn't come up.

**6. Redaction.** The skill does both: it rewrites, then the user edits.
- Checklist: credentials, tokens and keys; emails, names and handles; file paths (especially ones containing a user name); hostnames, IPs and internal or project URLs; organization, repository, product and client or employer names; code and quoted file contents; and any term the project's privacy rules say must never leave (from the interview's privacy sub-step, read from the instructions file).
- The skill rewrites any match into generic wording ("a config file", "the project's test command"). It then shows the **final text, exactly as it will be posted**, with a list of what it changed, and says the issue will be public and that edits stay in its history. The user approves or edits. Nothing is posted without that yes. The approval prompt for the send command is the second approval (ADR 0011).
- `private` mode is never offered and never sends (ADR 0014).

**7. The send itself.**
- **With the PR host's tool:** create the issue with the body from a file, laid out exactly like the form renders (`### <Label>` per field), so triage reads form-made and tool-made issues the same way. Title: `Process feedback: <N> entries (<plugin version>)`. **No label flag:** it's dropped for anyone without push access [S7]. Triage finds feedback issues by label or by that title prefix, and adds the label.
- **Without it:** a prefilled form link (`?template=process-feedback.yml` plus field IDs, no `labels=`) when the whole encoded URL is under 6,000 characters. The user opens it, reviews it on GitHub and submits it, and the form applies its label. If it's longer, give the plain form link and the text to paste into its entries field.
- **Email is dropped:** it needs an address that isn't a person's (public-repo rules), and the two paths above cover every user.

**8. `ask-every-wrap`.** Kept and defined: `wrap` offers to send whenever there is at least one unsent entry, not only at the threshold. `start` and the session-start hook still wait for the threshold, so the extra asking happens only where work has just finished. It already ships as an option in the setup interview, so dropping it would break configs.

**Issue form (PR 3).** Fields follow from 4 and 7, so they are batch fields, not per-entry ones:
- plugin version and host (inputs)
- entries (a required textarea, in the log's entry format, where pattern ID and type live)
- a required checkbox: "This describes the process only, with no project details, and I understand it's public"

It has the `process-feedback` label (PR 3 creates it in the repo first, or the form won't apply it), and a title prefix matching 7. No `config.yml`: blank issues stay allowed for ordinary bugs.

## Consequences
- The hook, `start` and `wrap` count the same way, and the header's format example is no longer counted (M4 question 2's bug).
- Tool-made issues don't carry the label until triage adds it. Triage has to search by title prefix too.
- The send path depends on issue forms, which are still a preview [S1]. Form-made and tool-made issues share one body layout, so if forms change, only the form file changes.
- Snoozes don't follow the user to another machine. That's acceptable for a reminder.
- Redaction is best effort. The real control is the user reading the exact text before it posts.
- PR 3's row in the M4 doc changes from per-entry fields to batch fields. PR 4 updates `P-feedback`, `catalog/config.md` (what `ask-every-wrap` and "never" do) and the counting rule in `start` and `wrap`.

## Sources (read 2026-12-03)
- S1 GitHub Docs, Syntax for issue forms: https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/syntax-for-issue-forms
- S2 GitHub Docs, Syntax for GitHub's form schema: https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/syntax-for-githubs-form-schema
- S4 github/issue-parser (rendered form layout): https://github.com/github/issue-parser
- S5 gh manual, `gh issue create`: https://cli.github.com/manual/gh_issue_create
- S6 cli/cli #5865 (issue forms not supported): https://github.com/cli/cli/issues/5865
- S7 GitHub REST, Create an issue (labels need push access): https://docs.github.com/en/rest/issues/issues#create-an-issue
- S8 GitHub Docs, Creating an issue (URL query parameters): https://docs.github.com/en/issues/tracking-your-work-with-issues/using-issues/creating-an-issue
- S9 Community report of an ~8 KB URL limit: https://github.com/sindresorhus/np/issues/501
- S11 OWASP Logging Cheat Sheet: https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html
- S12 Sentry server-side data scrubbing: https://docs.sentry.io/security-legal-pii/scrubbing/server-side-scrubbing/
- S13 VS Code wiki, Submitting bugs and suggestions: https://github.com/microsoft/vscode-wiki/blob/main/Submitting-Bugs-and-Suggestions.md
- S14 GitHub Docs, Tracking changes in a comment: https://docs.github.com/en/communities/moderating-comments-and-conversations/tracking-changes-in-a-comment
- S15 anthropics/claude-code #29121 (agent-drafted reports leaking details): https://github.com/anthropics/claude-code/issues/29121
- S16 GitHub Docs, Renaming a repository: https://docs.github.com/en/repositories/creating-and-managing-repositories/renaming-a-repository
- S17 GitHub Docs, Transferring a repository: https://docs.github.com/en/repositories/creating-and-managing-repositories/transferring-a-repository
- S20 cli/cli #345 (gh and renamed remotes): https://github.com/cli/cli/issues/345

Not checked: whether a form's labels are applied when someone without triage access submits it (expected, since the form adds them, but not seen), and the exact 404 for a `labels=` link. PR 3's test issue covers the first.
