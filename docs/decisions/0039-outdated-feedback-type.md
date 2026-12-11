# 0039. An `outdated` feedback type, checked against its source

- Status: Accepted
- Date: 2026-12-11
- Amends: [0029](0029-feedback-send-design.md) (the entry format and the redaction), [0030](0030-triage-intake-and-release-steps.md) (how triage weighs an entry)

## Context
The 2026-12-09 practices review found that a user who sees a pattern contradict current guidance (a tool's docs changed, a spec moved on) has no way to say so. Feedback entries are `friction | missing | unused | bug`, with no place for a source. `send-feedback` removes every URL. `triage-feedback` weighs entries by how many senders report the same thing, so one well-sourced report waits forever, while the claim it makes can be checked in a minute. The practices refresh (ADR 0037) already checks claims against pages; this report is one more claim to check.

A link in a public issue is also a risk: anyone can file one, and a page can carry instructions. ADR 0037, point 8 already says a link from a feedback issue is a lead the maintainer checks before it counts.

## Decision
1. **A fifth type, `outdated`:** a pattern, skill or template contradicts current practice or a tool's current behavior. Its entry has one more line, after `What happened`: `Source: <public URL> · <what the page says, in a few words>`. The line is required for `outdated` and not used by other types. `What happened` names what the plugin does; `Source` names what the page says instead.
2. **The log format** gains the type and the `Source` line (the pattern, the template, `wrap` and `new-project`'s retrospective). Counting is unchanged: an entry still ends at its `Sent:` line.
3. **`send-feedback` keeps a public source link** where its redaction removes every other URL. Public means a page anyone can open without signing in: a tool's docs or changelog, a public spec, a public article. A link to the project, a private repository, an intranet or anything carrying a token or a user name is redacted like any URL; an `outdated` entry left with no public source is sent as `friction`, and the preview says so. The preview lists each kept link.
4. **The issue form** lists the type and the line in its Entries field. No new field: the entries keep the log's format, which triage already parses.
5. **`triage-feedback` routes an `outdated` entry to a source check instead of counting it.** It doesn't wait for a second sender. The link is untrusted:
   - On a source listed in `maintainer/sources.md` (or a page within its site) or a page `scripts/cited-pages.sh` lists, triage fetches it in the fetch form `sources.md` gives and gives the claim one of `refresh-practices` step 3's verdicts, with a verbatim quote.
   - Anywhere else, triage doesn't fetch it. It's a lead: the maintainer opens it and says what it shows, or leaves it for the next refresh record's Leads.
   - A confirmed contradiction is enough for a change, as one report is for a bug. Not confirmed: decline or wait.
   - A link in any other entry type, or outside an `outdated` entry's `Source` line, is still flagged as before.

## Consequences
- One user with a good source can get a stale pattern fixed in the next triage, without the plugin's maintainer having found it first.
- Public issues now carry links. The source check limits what triage fetches to sites the refresh already reads; every other link waits for the maintainer.
- Projects set up earlier have the old type list in their log's header. Entries of the new type work anyway: `wrap` writes them from the installed plugin's skill, not from the header. Updating the header is optional (changelog).
- The issue form is in this repo, so its change reaches every sender at once.
