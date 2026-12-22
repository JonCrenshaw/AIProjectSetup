---
name: new-project
description: Set up a new project for working with an AI agent. Runs a discovery interview (the whole idea first, questioned in rounds until its structure holds, then the user's expertise, where wrong answers would hurt, who decides what, the load-bearing principle, which docs it needs, which patterns to use), shows the files it will write, writes them from the plugin's templates (a vision doc among them), has a fresh-context reader list what a session would still have to assume, offers a project git identity, and ends with a short retrospective on the interview itself. Use when the user asks to set up, bootstrap or start a new project with this plugin, in an empty or nearly empty folder.
---

# New project

Builds a project's setup from the catalog: [`P-instructions`](../../catalog/patterns/P-instructions.md), [`P-principle`](../../catalog/patterns/P-principle.md), [`P-authority`](../../catalog/patterns/P-authority.md), [`P-now`](../../catalog/patterns/P-now.md), [`P-adr`](../../catalog/patterns/P-adr.md), [`P-docs`](../../catalog/patterns/P-docs.md), [`P-feedback`](../../catalog/patterns/P-feedback.md), plus each recommended pattern the user enables ([`P-vision`](../../catalog/patterns/P-vision.md) among them). Design of step 1's rounds, step 10.5's goldfish check and the git identity offer: ADR 0056 in the plugin repo. Templates and their placeholder rules: [`catalog/templates/README.md`](../../catalog/templates/README.md). Config keys: [`catalog/config.md`](../../catalog/config.md).

## Before you start

- **Check the folder.** If it already has `AGENTS.md`, a host instructions file (see each host adapter's "Instructions file name") or `.setup/`, stop: this skill is for new projects. Say what you found and offer the `retrofit` skill instead: it brings an existing project, or an older setup, onto the plugin. A README, licence, `.gitignore` or an empty git repo is fine.
- **Write nothing outside the project folder**, and nothing at all until the user approves the file list in step 10. Commit nothing except the one setup commit in Finish.
- **Interview style:** one step at a time, short questions, a suggested answer where you can make one (step 1's rounds ask a few related questions at once). "Skip" is always fine: a skipped answer drops its line from the files (template rule "no answer, no line"). Keep notes of the answers as you go; you'll need them for step 10 and the retrospective.

## The interview

1. **The idea, in rounds.** The rest of the interview, and every session after it, works from what this step draws out.
   1. **The whole idea.** Ask the user to describe the project and who it's for, in as much detail as they like: what it does, why it should exist, what they picture. Don't ask for a paragraph; a long answer is better here.
   2. **Basics.** A name? Code or not code? Solo or shared? Which AI tool(s) will work on it? Draft what you can from 1.1.
      → `project_name`, `project_description` (a few sentences, drawn from 1.1 and the rounds), config `project.kind`, `project.team`, `hosts` (host adapter names under the plugin's `hosts/`; a tool without an adapter still gets `AGENTS.md`).
   3. **Rounds.** Question the idea until its structure holds, before anything is planned. Each round asks a few related questions, each with a suggested answer drawn from what the user has said, and reads back what it learned. Cover these, fitted to the project kind (for non-code, the reader's or audience's experience takes the core loop's place, and a topic that doesn't apply is skipped):
      - **The core loop:** "Picture a session (a visit, a reading) from start to end: what does the user do, and what does the product do?" Then the modes, if it has more than one.
      - **What's wrong with what exists:** what people use today and why it falls short. A gap the user can't name is a research item.
      - **The first user and the honest success test:** who uses it first, and what would show it works (not "people like it").
      - **The tensions in the picture:** where two wishes pull against each other, and which wins. Always ask, where they apply: what an AI part may decide and what it may never decide; where content or data comes from, and who owns it; what it costs to run, and who pays.
      - **v1's shape:** the least that passes the success test; what comes later; what's out of scope; what the product must never do.
      An answer of "I don't know yet" is fine: record it as a research item, not a guess. Stop when you can read back the core loop and v1 in a few sentences and the user agrees, or when the user says enough. The later steps draw their suggestions from the rounds (the principle, the correctness rules, the doc rows, the first step) and the vision doc (step 8, `P-vision`).
      → `vision_*` (the [`vision.md`](../../catalog/templates/vision.md) template's placeholders), research items for its **Open questions**.
   4. **Where it lives and how it's reached.**
      - **Public-facing output?** If the project produces something an audience will see or buy (a blog, newsletter, site, app, course), ask how it reaches people: end format (static site, hosted platform, email, app store…), channels (social, search, communities), and access (free, paid, gated). "Defer" is fine, but record the options still open, so step 6 and the conventions can keep the build from depending on one choice.
      → `distribution`: one sentence with the choices made and the options still open.
      - **Where will the repository live?** Local only, a private remote (e.g. a private GitHub repo), or a public one. "Decide later" is fine. If public, say that everything committed will be public, and carry that into step 4.
      → config `project.remote`: `local`, `private` or `public` (omit for "decide later"). The first `wrap` reads it: it offers to create a missing remote with that visibility, or stops after the commit for `local`.

2. **Time pattern.** Steady (most days) or bursty (intense stretches, then weeks away)?
   → bursty: `staleness.recap_after_days: 7`, and if a first milestone doc is written (step 10), note there that PRs stay small. Steady: keep the default.

3. **Expertise.** Where are you strong, and where are you new? (Tools, languages, the domain.)
   → `user_expert_areas`, `user_new_areas`.

4. **Where wrong answers would hurt.** What mistakes in this project would be costly, embarrassing or hard to spot? (Wrong numbers, leaked data, broken builds for others, factual errors, legal wording…) Turn each into a checkable principle, one bullet each, and read them back.
   → `correctness_principles`. If one would need a repeatable audit, mention the optional `P-domain-audit` pattern as "available later".
   - **Privacy sub-step.** Run it when anything so far suggests confidential material: a client or employer context, other people's personal data, privileged or embargoed sources, credentials, unpublished business plans. Ask these four together, each with a suggested answer, and let the user change any: what counts as sensitive here? Where may it live (default: one gitignored folder, e.g. `private/`)? How is it marked where it's referenced? What must never leave it (commits, drafts, published output, feedback)? Then read back the rules.
   → a correctness principle for it; a convention naming the folder and the marking; the folder's line for `.gitignore`. Also note it for step 9.

5. **Who is the authority on what.** What does the user decide (taste, priorities, domain rules they know)? What should the agent research and bring sources for?
   → `user_decides`, `agent_researches`.

6. **The load-bearing principle.** "What's the one design rule that, if broken, makes this hard to change later?" If the user isn't sure, suggest two or three candidates from steps 1–4 (e.g. "content is data, not code"; "the core never knows about the UI") and let them pick or rewrite one. Ask what a change that breaks it would look like.
   → `load_bearing_principle`, `principle_symptom`. See [`P-principle`](../../catalog/patterns/P-principle.md).

7. **Doc map.** Ask: "What will someone (you later, a collaborator, or the agent) need explained, and where should it live?" Then:
   1. Say that every project gets the five starter rows (instructions file, `now.md`, decision records, README, requirements) and that they're already in the map. Rows for pattern homes (milestones, ideas, vision) are added in step 10 if step 8 turns those patterns on.
   2. Work out the shape: code or non-code from step 1. Add **data-heavy** when the answers mention tables, datasets, metrics, dashboards or reports; if unclear, ask "Will it hold data that people query or report from?"
   3. Suggest rows from [`P-docs`](../../catalog/patterns/P-docs.md) ("Suggested rows by shape") for that shape, plus data-heavy if it applies: the ones the answers so far point to, each with a one-line reason. Offer the rest of each shape's list in one line. Add any kind the user names that the list lacks. Homes follow any layout the user has described; otherwise use the defaults, and step 10's file list reads them back with the conventions.
   4. Read the rows back. The user keeps, rewrites or drops each one; dropping all of them leaves the starter map. If a kept row overlaps a starter row (a reference doc and the README's "how to use it"), narrow one so each kind has one home. Homes that don't exist yet are planned: create no files for them.
   5. Optional columns: if `project.team` isn't `solo`, offer **Owner**: a role ("maintainer", "whoever changes the model"), never a person's name. Starter-row defaults: instructions file, README and requirements → maintainer; `now.md` → whoever runs the session; decision records → whoever makes the decision. If the user has a command that checks a row, offer **Checked by**. A chosen column is added to the header and every row, starter rows included; a row with nothing for it gets `—`.
   → `doc_map_rows`: one table row per kept suggestion (step 10 adds the rows by pattern).

8. **Patterns.** Core patterns are always on (the `tier: core` files in `catalog/patterns/`). For each recommended pattern, read its "Signals to add it" and "When you don't need it" against the answers so far, and propose on or off with a one-line reason:
   - [`P-inbox`](../../catalog/patterns/P-inbox.md): on unless the user prefers an issue tracker.
   - [`P-milestones`](../../catalog/patterns/P-milestones.md) and [`P-ideas`](../../catalog/patterns/P-ideas.md): on when the work will run to more than a couple of PRs.
   - [`P-gates`](../../catalog/patterns/P-gates.md): code projects with a test, lint or build command. If on, ask for the commands → `gates`.
   - [`P-permissions`](../../catalog/patterns/P-permissions.md): on when a host in `hosts` has a settings template in its adapter (its notes' "Permission model" row). If on, ask, each with a suggested answer:
     - Besides read-only commands and the gates, any command you'd like to run without a prompt (a dev server, a formatter)? Don't add an outward-facing command (push, merge, release, publish, creating issues, comments or repositories, sending messages, deleting remote data) or a local commit, and say why: it would remove the tool's own check on that command, and commits happen only in a wrap. A user who still wants one can add it to their own settings by hand. → `permissions.allow`.
     - Turn the plugin on for everyone who opens the folder? Suggest yes if `project.team` is `shared` or `project.remote` is `public`. Say that collaborators still trust the folder and install the plugin themselves, → `permissions.auto_enable`.
     - If yes: give everyone who trusts the folder each new plugin release automatically? Say that each release includes the plugin's hooks, which run on their machines, and that a no leaves each person to turn updates on for themselves in this project (the report says how). Suggest yes if `project.team` is `solo`, no if `shared` (ADR 0046). → `permissions.auto_update`.
   - [`P-vision`](../../catalog/patterns/P-vision.md): on for every project kind unless it's a throwaway script or a one-off document. If the README already says what the product does, keep it on with the README as its home (`paths.vision` set to it), and add only the sections it lacks. If on, read back the vision's sections as step 1's rounds filled them, and the research items under **Open questions** → the vision doc in step 10, at `paths.vision`.
   - **Status line** (part of core [`P-context`](../../catalog/patterns/P-context.md), asked whether or not `P-permissions` is on): for each host whose adapter has a status line template, show context usage in the status line? Suggest yes, and say it also feeds the context nudge (offers to checkpoint at 60% and 90% used; `context.nudge_at` and `context.urgent_at` change those). (No config key for the status line: it's recorded only by the file being there.)
   Name the optional patterns in one line as "available later" without generating anything. The user confirms the list → config `patterns` (every enabled ID, core included).

9. **Feedback preference.** Explain in two sentences: the plugin keeps a local log of friction with its *process* (never the project), and can offer to send it upstream as a public issue, which the user previews every time. Then ask:
   - Is this an employer or confidential project? If yes, propose `private` (log stays local, nothing is ever sent). If only some material is sensitive (step 4's privacy sub-step ran but the project itself isn't confidential), say that the log never holds project data, so `threshold` is still reasonable, and let the user pick.
   - Otherwise: offer to send when it's worth it (`threshold`, the default), ask at every wrap (`ask-every-wrap`), or never log at all (`never`).
   → `feedback.mode`.

10. **Generate.**
   1. Ask for the first concrete step (→ `next_step`) and, if `P-milestones` is on, whether there's a first milestone in mind (→ `milestone_*`; skip the file if not). For a milestone, also ask for its first PR or two (contents and done-when) and put them in the doc's PR table in place of the hint row. If the user has none yet, keep the hint row, and don't name PRs in `now.md`. Also ask where later milestones will be listed (a plan or roadmap file, existing or to be written): that path goes in the doc map's roadmap row (`P-docs`, "Rows by pattern"). "Decide later" leaves the row out; no file is created either way.
   2. Work out `conventions`: for any project in git, commit style (Conventional Commits unless the user has one; a non-code project may use its own types, such as `content:`) and branch names (`<type>/m<N>-<slug>` if `P-milestones` is on, else `<type>/<slug>`), since the wrap names branches by them. Then, for code, anything the user said about layout; for non-code, file naming and where drafts live. Read them back in the file list.
   3. **Show the file list** before writing anything: each path, the template it comes from, one line on what's in it. Include:
      - `AGENTS.md` from [`templates/AGENTS.md`](../../catalog/templates/AGENTS.md), with each enabled non-core pattern's Markdown snippet (from its `## Implementation`) at `{{pattern_sections}}`, in catalog order, with paths changed to this project's. If the user has said in their own words that commits or merges need no yes each time, replace the template's "Never run its git steps without a yes." with `P-wrap`'s standing-permission sentence, naming only the steps they named, and read it back: it holds for every session on the project, and for everyone who works on it if the project is shared. Never suggest it (ADR 0057).
      - Each host's shim instructions file, from that host's adapter ("Instructions file name" in `hosts/<host>/notes.md`).
      - `{{paths.now}}` from [`templates/now.md`](../../catalog/templates/now.md).
      - `.setup/config.yml` from [`templates/config.yml`](../../catalog/templates/config.yml): the setup record (`plugin_version` from the plugin's manifest, `patterns`, `hosts`, `project`) plus only the keys whose values differ from the defaults.
      - `{{paths.doc_map}}` from [`templates/doc-map.md`](../../catalog/templates/doc-map.md): the five starter rows, the rows for each enabled pattern listed in `P-docs` "Rows by pattern" (the roadmap row only if step 10 got a path), and the rows from step 7, with any optional column it added.
      - `{{paths.decisions}}README.md` from [`templates/decisions-README.md`](../../catalog/templates/decisions-README.md).
      - `{{paths.feedback}}` from [`templates/feedback.md`](../../catalog/templates/feedback.md), unless `feedback.mode` is `never`.
      - `.gitattributes` from [`templates/gitattributes`](../../catalog/templates/gitattributes), only if the project has none: it stores text files with LF line endings on every OS, so edits made on Windows don't rewrite whole files.
      - `.gitignore` (created if missing), appended: the [`inbox.gitignore`](../../catalog/templates/inbox.gitignore) lines if `P-inbox` is on, the private folder from step 4 if any, `.setup/local/` (the plugin's per-machine state, written by skills and hooks on any host), and each host's local-only files (its adapter's "Local-only files").
      - If `P-vision` is on: `{{paths.vision}}` from [`templates/vision.md`](../../catalog/templates/vision.md), filled from step 1's rounds. Sections that don't fit the kind are left out. Each research item goes under **Open questions**, and if `P-milestones` is on, suggest one in the first milestone.
      - If `P-milestones` and a first milestone: the milestone doc from [`templates/milestone.md`](../../catalog/templates/milestone.md). In `now.md`, replace "none yet" on the **Milestone** line with a link to it.
      - If `P-milestones` or `P-ideas` is on and its folder would otherwise be empty: the folder with an empty `.gitkeep`, so `start` and `wrap` offer it as a triage home.
      - If `P-permissions` is on: each host's settings files, built as its adapter's notes say ("Permission model" row) from the adapter's templates, `gates`, `permissions.allow`, `permissions.auto_enable` and the status line answer. In the file list, show every allow rule, say that nothing outward-facing is on it, and say that the rules apply only once each person trusts the folder.
      - If `P-permissions` is off but the user said yes to the status line: each such host's settings file holding only the status line, and its script, as the adapter's notes say ("Context usage visible" row).
   4. On the user's yes, write the files. Then search every written file for `{{`: none may remain. Check `AGENTS.md` is under about 150 lines. Check any JSON file written parses.
   5. **Goldfish check.** Run it when there's a next step. A reader with none of the interview's context reads only what a new session would read: the instructions file, `now.md`, the vision doc and the first milestone doc, where written. It lists what a session with no memory of this interview would have to assume to take the next step: an undefined term, a choice nobody made, a missing input, a scope edge. Run it as a fresh-context subagent (the host adapter's "Fresh-context subagent" row). Give it those paths and this question, and nothing from the interview.
      - **Tell it what doesn't count.** Some hosts pass the user's messages on to a subagent whatever the prompt says. Add: "Your context may also hold messages from the session that started you. A new session won't have those: don't use them to settle an item, and if they say something the next step needs and the files don't, list it as a gap."
      - **No subagent?** Do it yourself, reading only those files, and say that it's a weaker check because you remember the interview.
      - **Show the list, in a message of its own.** Open with one or two sentences saying what the check is: a separate reader saw only the files a new session would see, and this is what it would have had to guess. Then every item it returned, numbered, each with a suggested answer. Shorten the wording if you like, but don't merge or drop items without saying which.
      - **Settle each item:** the user answers it (accepting all the suggestions at once is fine), marks it as a research item (into the vision's **Open questions**, or the milestone), or says it doesn't matter. Show the changes to the files before writing them. Nothing found is a fine result; say so.

11. **Retrospective.** In a message of its own, with no other decision in it (the goldfish list comes before, the git identity after), ask three short questions: which questions were unclear? What did you override from my suggestions? What was missing? Skip if `feedback.mode` is `never`. If you noticed suggestions the user overrode, show each as a draft entry and ask whether to log it: "no feedback" to the open questions doesn't answer that. Append one entry per point the user raises, or agrees to log, to the feedback log, process only (no names, paths, code or project details):

    ```markdown
    - YYYY-MM-DD · new-project.<step> · <plugin version> · <host> · friction|missing|unused|bug|outdated
      What happened (process only): ...
      Source: <public URL> · <what the page says>
      Suggestion: ...
      Sent: no
    ```

    `<step>` is the interview step number (1–11) the point is about, or `new-project` alone if it's about the whole interview. The `Source` line is only for `outdated` (a public page that contradicts the step); other types leave it out. Nothing to log is fine.

## Finish

1. **Setup commit**, after the retrospective so the feedback log goes in with it. `start` and `wrap` need a main branch with at least one commit. Not a git repository? Offer to initialise one (local only).
   - **Git identity.** Show the name and email git would commit as here, and where they come from (the project's own config, or the machine's global one). Offer to set a name and email for this project only, in the repository's own git config, never the global one. Suggest it when the identity comes from the global config and the project's audience differs (a public remote, a shared project, a work identity on a personal project). For a public remote, suggest the PR host's no-reply address, so a personal email isn't published in every commit. Nothing is committed: the identity lives in the repository's local config. A skip leaves git's identity as it is.
   - Then, with the user's yes, make one commit of the setup files on the main branch (`chore: set up project with AIProjectSetup`, or the project's style). This is the only commit made outside a wrap (ADR 0018 in the plugin repo); push nothing. If the user declines, say that the first `start` will see the setup as uncommitted work.
2. Report in a few lines: files written, patterns on, the feedback mode, the identity commits use, where the repository will live (and that the first wrap offers to create a missing remote; for a remote on a PR host, that once CI runs the gates, making that job a required check lets the wrap hand its merge to auto-merge, from the host adapter's "Wait for PR checks" row; ADR 0047), and the next step from `now.md`. If the host adapter's notes say how to keep the plugin up to date (an auto-update switch), add one line telling the user how to turn it on; with `permissions.auto_enable` on, follow the notes for a project whose settings declare the plugin's marketplace instead: with `permissions.auto_update` on, say the project's settings already give everyone updates; off, give the notes' per-project way and say collaborators do the same. Suggest starting the first real session with the `start` skill.

## Never

- Overwrite an existing file, except appending to `.gitignore`.
- Change the machine's global git config. The identity offer writes only the repository's own config.
- Write host settings files (permission allowlists, plugin auto-enable) unless `P-permissions` is on and the user approved them in the file list; write a status line only if the user said yes to it and approved the file list. Never put an outward-facing command on an allowlist yourself; never add `deny` rules (they would block the action even after approval).
- Put a keyed fact a skill reads (paths, gates, modes, patterns) anywhere but `config.yml`, or a prose answer (principle, authority, expertise, correctness, conventions) anywhere but `AGENTS.md`.
