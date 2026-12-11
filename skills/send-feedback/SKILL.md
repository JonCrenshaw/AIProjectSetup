---
name: send-feedback
description: Send the project's unsent process feedback to the plugin's own repository as one public issue. Rewrites project details into generic wording, shows the exact text, and posts only after the user approves it. Without the PR host's tool, gives a prefilled issue form link instead. Use when the user asks to send feedback, or when start or wrap offers to send and the user says yes.
---

# Send feedback

Implements the send step of [`P-feedback`](../../catalog/patterns/P-feedback.md) (ADR 0029). The issue form it targets is `.github/ISSUE_TEMPLATE/process-feedback.yml` in the plugin's repository; its header comment says what this skill depends on.

**Nothing is posted without the user's yes on the exact final text.** Issues are public, they show the sender's username, and edits stay in the issue's history.

## Project facts to read

`.setup/config.yml` if it exists; otherwise defaults (key reference: [`catalog/config.md`](../../catalog/config.md)):

| Key | Default |
|---|---|
| `paths.feedback` | `.setup/feedback.md` |
| `feedback.mode` | `threshold` |

Also read the project instructions file for privacy rules: anything it says must never leave the project (from the setup interview's privacy sub-step) is part of the redaction checklist.

From the plugin, not the project: `version` and `repository` in the plugin's manifest. The repository is where the issue goes. Never name a repository from memory or from the project.

## Steps

1. **Mode.**
   - `never`: there is no log to send. Say so and stop.
   - `private`: this project's feedback is never sent (ADR 0014). Say so and stop. If the project is no longer confidential, the user can change `feedback.mode` themselves.

2. **Read the unsent entries.** Use `P-feedback`'s counting rule: only lines that are exactly `  Sent: no`, after the `## Entries` heading. An entry runs from its `- YYYY-MM-DD · <pattern id> ·` line to its `Sent:` line. No unsent entries: say so and stop.

3. **Choose.** List the entries (date, pattern ID, type, first few words). All are sent unless the user leaves some out. Entries left out stay `Sent: no`.

4. **Redact.** Read each chosen entry against this checklist and rewrite every match into generic wording ("a config file", "the project's test command", "a client name"):
   - credentials, tokens and keys
   - emails, names of people, and user handles
   - file paths, especially ones containing a user name (a file name the plugin itself ships, like `now.md`, is fine)
   - hostnames, IP addresses, and internal or project URLs (one exception below)
   - organization, repository, product, client and employer names
   - code and quoted file contents from the project
   - anything the project's privacy rules say must never leave
   Keep the plugin's own names (pattern IDs, skill names, config keys, file names the plugin ships): triage needs them. Keep each entry's header line and its `What happened` / `Source` / `Suggestion` structure. Drop each entry's `Sent:` line; the body doesn't carry it.

   **An `outdated` entry's source link is kept** (ADR 0039), when it's public: a page anyone can open without signing in, such as a tool's docs or changelog, a public spec or a public article. Remove a query string or fragment that isn't needed to find the passage. The link is redacted like any URL if it points at the project, a private repository, an intranet or a signed-in page, or carries a token, a user name or an email. An `outdated` entry left with no public source goes as `friction` (change the type in its header line) with its `Source` line dropped; the preview says so. The log keeps the entry as written: it is local. The `Source` line's text after the link is redacted like the rest of the entry. A link anywhere else in an entry, even a public one, is removed.

5. **Build the issue.**
   - **Title:** `Process feedback: <N> entries (<plugin version>)`, or `1 entry` for one. Keep the `Process feedback: ` prefix exactly: triage finds tool-made issues by it.
   - **Body:** laid out exactly as the form renders, fields in this order, with the plugin version and host of this send (each entry keeps its own in its header line):

     ```markdown
     ### Plugin version

     <plugin version>

     ### Host

     <the agent product's name>

     ### Entries

     <the redacted entries, in the log's format, separated by one blank line>

     ### Public and process only

     - [x] This describes the process only, with no project details, and I understand it's public.
     ```

6. **Preview and approve.** Show, in one message:
   - the destination: `<repository>/issues`
   - the title and body **exactly as they will be posted**
   - a list of what step 4 changed (before → after, in a few words each), or "no changes"
   - each source link kept on an `outdated` entry, so the user sees exactly which links go out
   - that the issue is public, shows the sender's username, and that edits stay in its history
   Ask for a yes. If the user edits anything, show the whole text again and ask again. "Not now" stops here: write the snooze ("Offer and snooze" in `P-feedback`) and change nothing else.

7. **Send.**
   - **With the PR host's tool:** write the body to `.setup/local/feedback-body.md` (gitignored), create one issue in the destination repository with that title and the body from that file, and **no label** (the host drops labels from anyone without push access; the maintainer adds it when accepting the issue for triage). Delete the body file afterwards. Note the issue link it returns.
   - **Without the tool, or if creating the issue fails:** build a prefilled form link: `<repository>/issues/new?template=process-feedback.yml&title=<title>&plugin-version=<version>&host=<host>&entries=<entries>`, every value percent-encoded, and no `labels=` parameter. If the whole link is under 6,000 characters, give it: the user opens it, checks the form on the site, ticks the box and submits it, and the form adds its label. If it's longer, give the plain form link (`<repository>/issues/new?template=process-feedback.yml`) and the entries text to paste into its Entries field. Ask the user for the issue link once they've submitted it.

8. **Mark sent.** Only once the issue exists (the tool returned it, or the user says they submitted it): in the log, replace each sent entry's `  Sent: no` line with `  Sent: yes · <issue link> · <YYYY-MM-DD>`. Only under `## Entries`: the format example in the log's header has the same line and must stay as it is. If the user submitted through the link but has no issue link to give, use `<repository>/issues` as the link. Delete `.setup/local/feedback.json` if it exists (a send ends any snooze). Entries left out in step 3 stay as they are.

9. **Report.** The issue link (or that the user still has to submit the form), how many entries were marked sent, and that the log change is committed with the next wrap. If this ran inside a wrap, it is part of that wrap's commit.

## Never

- Post anything the user hasn't seen in its final form and approved.
- Send in `private` or `never` mode, or send an entry the user left out.
- Add anything about the project beyond the approved entries: no repository name, branch, file list or session details.
- Keep a link other than an `outdated` entry's public source.
- Add a label to a tool-made issue, or a `labels=` parameter to a link.
- Mark an entry sent before its issue exists.
- Commit: the log change goes into the next wrap.
