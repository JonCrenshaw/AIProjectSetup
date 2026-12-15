---
name: retrofit
description: Bring an existing project onto this plugin's process, or up to date with the installed plugin version. Adopt path (no setup record): reads the project's own files, drafts the setup interview's answers from them, asks only the gaps, and proposes the missing files, a doc map built from the docs that already exist, and the host's own move for older command files. Upgrade path (an older recorded version): lists what each release since asks of existing projects and checks each item against the project. Shows one list of proposed changes, writes only the approved ones on a work branch, summarizes what changed in how the user works, and hands the commit to the wrap. Use when the user asks to retrofit, adopt the plugin in an existing project, or upgrade a project's setup, or when start offers it.
---

# Retrofit

Design: ADRs 0044 and 0045 in the plugin repository. Builds on [`new-project`](../new-project/SKILL.md): its interview steps, templates and file list, reused by reference, never copied here. Patterns: the core ones (the `tier: core` files in [`catalog/patterns/`](../../catalog/patterns/)), [`P-docs`](../../catalog/patterns/P-docs.md) for the doc map, [`P-feedback`](../../catalog/patterns/P-feedback.md) for the retrospective. Config keys: [`catalog/config.md`](../../catalog/config.md).

## Before you start

- **Git.** The project must be a git repository with at least one commit on its main branch, since the wrap that ships this diffs against it. Without one, say so and stop: making that first commit is the user's, not this skill's.
- **Clean start.** Uncommitted changes would end up in retrofit's commit. If there are any, say so and ask the user to commit or stash them first, or to go on knowingly.
- **Write nothing** until the user approves the proposal (step 4), and then only the approved changes, plus the retrospective's feedback entries (step 7), which come from the user's own answers. Never commit, push or send feedback: the wrap does those, with its own yes.
- **Installed version:** `version` in the installed plugin's own manifest, in the plugin's folder, not the project's (each host adapter's "Install / manifest" row names the file). **Recorded version:** `plugin_version` in the project's `.setup/config.yml`.

## Steps

1. **Pick the path.** Read `.setup/config.yml` if it exists.
   - **Adopt:** no `.setup/`, or a config with no `plugin_version` (set up by hand, or before the key existed).
   - **Upgrade:** `plugin_version` older than the installed version.
   - **Up to date:** the recorded version is the installed one or newer. Say so and stop.
   Say which path and why in one line.

2. **Adopt: read first, ask the gaps.**
   1. **Read the project:** its instructions file(s) (`AGENTS.md` and any host instructions file named in an adapter's "Instructions file name" row; the ones present suggest the hosts in use), README, docs folder, any `now.md`, decision records, plan or roadmap, `.gitignore`, the remote (`git remote -v`) and, for code, the test, lint and build commands it already has (package scripts, a makefile, CI config).
   2. **Draft `new-project`'s answers** for its steps 1–9, plus the next step and conventions from its step 10.1–10.2, each from what you read (conventions from the git history and instructions file). Show each draft with the file it came from ("load-bearing principle: from README, 'Design'"). Ask, as `new-project` words it, each question you found no answer for, even inside a step that is partly answered; "skip" is fine, as there.
      - **Where found answers go.** An answer already in the project's instructions file stays there, since every session reads it: don't copy it. An answer found elsewhere (the README, a design doc) is written into `AGENTS.md` as `new-project` would write it, shown in full, since skills and sessions read the instructions file and not every doc; the source stays as it is, and the doc map row for it names the source as a second place to check when it changes. A template section whose answers all stay in the host file keeps its heading with a one-line pointer to them, so a session reading only `AGENTS.md` still finds them.
   3. **Doc map** (`new-project` step 7, with `P-docs`): suggest rows for the kinds of explanation the project already has, and make each existing doc the home of its row; an existing doc is never replaced by a new file. Add the five starter rows, pointing at the files that already fill them, or at the files this proposal adds (a starter row with no file yet, such as a README section for requirements, is a planned home, as in `new-project`). Rows for kinds the project lacks are offered as in `new-project`, as planned homes with no file. Where existing docs overlap (the same kind explained in two places), narrow the rows as `new-project` step 7.4 says, so each kind has one home; the docs themselves stay as they are.
   4. **Patterns** (`new-project` step 8): core patterns are always on; propose each recommended one from its signals and what the project already has (a notes inbox, milestone docs, a CI gate). Host settings: offer a settings file only where the project has none, built as `new-project` step 10 says. An existing settings file stays as it is; say so in the summary.
   5. **Older host formats.** For each host in use, read its adapter notes' "Older formats" row. For each file in an older format that has a documented move, propose that move, one item per file, each approved on its own. It's optional: say that the old files keep working where the notes say so, and what the notes say about when the moved file can run (whether the agent may invoke it on its own).
   6. **Files to add:** from `new-project` step 10's file list, only what the project lacks. Pattern snippets (`new-project` step 10.3) get the project's paths, and a sentence that doesn't fit the project is left out (a CI sentence where there's no CI). Show added text in full.
      - **Instructions file.** No `AGENTS.md`: propose one from the template, filled as above, and, where a host instructions file exists (the adapter's "Instructions file name" row), add the host's import line at its top as the adapter's notes say, leaving the project's own text below it. An `AGENTS.md` without the plugin's sections (session start, save as you go, wrap, and the enabled patterns' sections): propose adding the missing sections to it.
      - **`.setup/config.yml`** records `patterns`, `hosts` and `project`, plus only the keys whose values differ from the defaults (paths the project already uses, its gates). `plugin_version` is the proposal's last item (step 4), not part of this one; it goes at the top of the setup record, as in the template.
      - **`now.md`** from the template, with the project's actual state: the work branch named in the proposal as the active branch, what's in flight from what you read, and the user's next step.

3. **Upgrade: what changed since.**
   1. Read the plugin's `CHANGELOG.md`, every release after the recorded version up to the installed one. Since 0.7.0 each entry's lead line says "Nothing for projects to change" or what a project set up earlier must or may do; older entries say it in their bullets ("projects set up earlier can…", "isn't required" is a may). List each item, oldest first, with its version and whether it's a must or a may.
   2. **Check each item against the project's files:** the user may already have made the change by hand, or the item may not apply (a pattern that's off, a host not in use). Mark each as needed, done already or not applicable, with what you saw. If an item assumes something the project lacks (a section, a header), propose that part from its template too, and say so.
   3. Also run step 2.5 (older host formats), since a format may have aged since the project was set up.
   4. **Baseline.** The changelog covers only releases after the recorded version, and a setup can have gaps from before it. Check the project against `new-project` step 10's file list for its enabled patterns and hosts: missing files and `.gitignore` lines; plugin sections of the instructions file (session start, save as you go, wrap, conventions, the enabled patterns' sections) that are missing, or present but different in substance from the current template (a missing rule, not a rewording); headers of plugin-written files; and starter rows missing from the doc map (in the map's own columns; a home with no file yet is a planned home, as in step 2.3). Propose each gap with "missing from the current setup" or "differs from the current template" as its reason, a section that differs as a before and after. Don't re-ask the interview, and leave out files that depend on an interview answer the project never gave (a status line, host settings): the adopt path or the user can add those.
   5. Show the releases with nothing to change in one line, so the user sees the whole range was read. If every item is done already or not applicable and the baseline finds nothing, the proposal is the version update alone.

4. **Propose.** One list before writing anything, naming the work branch it will go on (step 5). Each change has: the file it touches, what it does (create, add lines, a before and after for a plugin-written file, a move), and its reason (the pattern, the `new-project` step, the changelog entry or the adapter's older format). The last item, on either path, writes the installed version into `plugin_version`. The user approves all, some or none. Each file is its own item, and a change to a file the plugin wrote (`.setup/config.yml`, the doc map, the decisions README, the feedback log's header, the plugin's sections of the instructions file) is approved on its own. On the adopt path, `now.md` is one of the items.
   - **None approved:** say nothing was written. Skip steps 5, 6 and 8; still offer the retrospective (step 7).

5. **Write on a work branch.** Create the branch the proposal named: by the project's convention where it has one (its instructions file or git history), otherwise `chore/retrofit`. Then write only the approved changes. A move uses the version control's move (`git mv`), content unchanged. Afterwards: search every written file for `{{` (none may remain), check `AGENTS.md` is under about 150 lines, and check any JSON file written parses.

6. **Summary in chat.** Briefly, and in chat only (not a file): what changed in how the user works (steps that are new to their sessions: start, checkpoint, wrap…), the skills and hooks they now have (on the upgrade path, only what's new), what stays as it was (their docs, their settings file, files kept in an older format), and what they declined.

7. **Retrospective.** As `new-project` step 11: which questions or proposals were unclear, what the user overrode, what was missing. Skip if `feedback.mode` is `never`. Log each point to the feedback log in its entry format, with the step as `retrofit.<step>` (this skill's step number) or `retrofit` alone. Nothing to log is fine. On the adopt path the log is one of the files step 5 wrote; if it wasn't written (none approved, or the user declined it), there's nowhere to log: skip it.

8. **Hand to the wrap.** Offer the project's `wrap` for the commit, push, PR and merge. Its consistency check and gates run on the change, and a missing remote is handled as any wrap handles it. If the user declines, the changes stay on the work branch, uncommitted, and the next `start` sees them.

## Never

- Rewrite or reword the project's own docs: its README, design docs, decision records and its own text in the instructions file. Added lines or sections are proposed in full. Files and sections the plugin wrote may change, each as a before and after approved on its own.
- Delete a file. A move keeps the file's content and history.
- Change code, CI, tests or build files.
- Write or change host settings without approval, or put an outward-facing command on an allowlist (`new-project`'s rules apply).
- Write anything outside the project, scratch files included.
- Commit, push or send feedback.
