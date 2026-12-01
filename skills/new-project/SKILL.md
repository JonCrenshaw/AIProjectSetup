---
name: new-project
description: Set up a new project for working with an AI agent. Runs a short discovery interview (what the project is, the user's expertise, where wrong answers would hurt, who decides what, the load-bearing principle, which patterns to use), shows the files it will write, writes them from the plugin's templates, and ends with a short retrospective on the interview itself. Use when the user asks to set up, bootstrap or start a new project with this plugin, in an empty or nearly empty folder.
---

# New project

Builds a project's setup from the catalog: [`P-instructions`](../../catalog/patterns/P-instructions.md), [`P-principle`](../../catalog/patterns/P-principle.md), [`P-authority`](../../catalog/patterns/P-authority.md), [`P-now`](../../catalog/patterns/P-now.md), [`P-adr`](../../catalog/patterns/P-adr.md), [`P-docs`](../../catalog/patterns/P-docs.md), [`P-feedback`](../../catalog/patterns/P-feedback.md), plus each recommended pattern the user enables. Templates and their placeholder rules: [`catalog/templates/README.md`](../../catalog/templates/README.md). Config keys: [`catalog/config.md`](../../catalog/config.md).

## Before you start

- **Check the folder.** If it already has `AGENTS.md`, a host instructions file (see each host adapter's "Instructions file name") or `.setup/`, stop: this skill is for new projects. Say what you found and that the plugin's later `retrofit` skill covers existing setups. A README, licence, `.gitignore` or an empty git repo is fine.
- **Write nothing outside the project folder**, and nothing at all until the user approves the file list in step 9. Commit nothing except the one setup commit in Finish.
- **Interview style:** one step at a time, short questions, a suggested answer where you can make one. "Skip" is always fine: a skipped answer drops its line from the files (template rule "no answer, no line"). Keep notes of the answers as you go; you'll need them for step 9 and the retrospective.

## The interview

1. **Basics.** What is the project and who is it for (one paragraph)? A name? Code or not code? Solo or shared? Which AI tool(s) will work on it?
   → `project_name`, `project_description`; config `project.kind`, `project.team`, `hosts` (host adapter names under the plugin's `hosts/`; a tool without an adapter still gets `AGENTS.md`).
   - **Public-facing output?** If the project produces something an audience will see or buy (a blog, newsletter, site, app, course), ask how it reaches people: end format (static site, hosted platform, email, app store…), channels (social, search, communities), and access (free, paid, gated). "Defer" is fine, but record the options still open, so step 6 and the conventions can keep the build from depending on one choice.
   → `distribution`: one sentence with the choices made and the options still open.
   - **Where will the repository live?** Local only, a private remote (e.g. a private GitHub repo), or a public one. "Decide later" is fine. If public, say that everything committed will be public, and carry that into step 4.
   → config `project.remote`: `local`, `private` or `public` (omit for "decide later"). The first `wrap` reads it: it offers to create a missing remote with that visibility, or stops after the commit for `local`.

2. **Time pattern.** Steady (most days) or bursty (intense stretches, then weeks away)?
   → bursty: `staleness.recap_after_days: 7`, and if a first milestone doc is written (step 9), note there that PRs stay small. Steady: keep the default.

3. **Expertise.** Where are you strong, and where are you new? (Tools, languages, the domain.)
   → `user_expert_areas`, `user_new_areas`.

4. **Where wrong answers would hurt.** What mistakes in this project would be costly, embarrassing or hard to spot? (Wrong numbers, leaked data, broken builds for others, factual errors, legal wording…) Turn each into a checkable principle, one bullet each, and read them back.
   → `correctness_principles`. If one would need a repeatable audit, mention the optional `P-domain-audit` pattern as "available later".
   - **Privacy sub-step.** Run it when anything so far suggests confidential material: a client or employer context, other people's personal data, privileged or embargoed sources, credentials, unpublished business plans. Ask, one at a time: what counts as sensitive here? Where may it live (default: one gitignored folder, e.g. `private/`)? How is it marked where it's referenced? What must never leave it (commits, drafts, published output, feedback)? Then read back the rules.
   → a correctness principle for it; a convention naming the folder and the marking; the folder's line for `.gitignore`. Also note it for step 8 (propose `private`).

5. **Who is the authority on what.** What does the user decide (taste, priorities, domain rules they know)? What should the agent research and bring sources for?
   → `user_decides`, `agent_researches`.

6. **The load-bearing principle.** "What's the one design rule that, if broken, makes this hard to change later?" If the user isn't sure, suggest two or three candidates from steps 1–4 (e.g. "content is data, not code"; "the core never knows about the UI") and let them pick or rewrite one. Ask what a change that breaks it would look like.
   → `load_bearing_principle`, `principle_symptom`. See [`P-principle`](../../catalog/patterns/P-principle.md).

7. **Patterns.** Core patterns are always on (the `tier: core` files in `catalog/patterns/`). For each recommended pattern, read its "Signals to add it" and "When you don't need it" against the answers so far, and propose on or off with a one-line reason:
   - [`P-inbox`](../../catalog/patterns/P-inbox.md): on unless the user prefers an issue tracker.
   - [`P-milestones`](../../catalog/patterns/P-milestones.md) and [`P-ideas`](../../catalog/patterns/P-ideas.md): on when the work will run to more than a couple of PRs.
   - [`P-gates`](../../catalog/patterns/P-gates.md): code projects with a test, lint or build command. If on, ask for the commands → `gates`.
   - [`P-permissions`](../../catalog/patterns/P-permissions.md): when a host has a permission model. Its file comes from the host adapter in a later plugin version; record it now, write nothing for it, and say so.
   Name the optional patterns in one line as "available later" without generating anything. The user confirms the list → config `patterns` (every enabled ID, core included).

8. **Feedback preference.** Explain in two sentences: the plugin keeps a local log of friction with its *process* (never the project), and can offer to send it upstream as a public issue, which the user previews every time. Then ask:
   - Is this an employer or confidential project? If yes, propose `private` (log stays local, nothing is ever sent).
   - Otherwise: offer to send when it's worth it (`threshold`, the default), ask at every wrap (`ask-every-wrap`), or never log at all (`never`).
   → `feedback.mode`.

9. **Generate.**
   1. Ask for the first concrete step (→ `next_step`) and, if `P-milestones` is on, whether there's a first milestone in mind (→ `milestone_*`; skip the file if not).
   2. Work out `conventions`: for code, commit style (Conventional Commits unless the user has one), branch names (`<type>/m<N>-<slug>` if `P-milestones` is on, else `<type>/<slug>`), and anything the user said about layout; for non-code, file naming and where drafts live. Read them back in the file list.
   3. **Show the file list** before writing anything: each path, the template it comes from, one line on what's in it. Include:
      - `AGENTS.md` from [`templates/AGENTS.md`](../../catalog/templates/AGENTS.md), with each enabled non-core pattern's Markdown snippet (from its `## Implementation`) at `{{pattern_sections}}`, in catalog order, with paths changed to this project's.
      - Each host's shim instructions file, from that host's adapter ("Instructions file name" in `hosts/<host>/notes.md`).
      - `{{paths.now}}` from [`templates/now.md`](../../catalog/templates/now.md).
      - `.setup/config.yml` from [`templates/config.yml`](../../catalog/templates/config.yml): the setup record (`plugin_version` from the plugin's manifest, `patterns`, `hosts`, `project`) plus only the keys whose values differ from the defaults.
      - `{{paths.doc_map}}` from [`templates/doc-map.md`](../../catalog/templates/doc-map.md): the four starter rows.
      - `{{paths.decisions}}README.md` from [`templates/decisions-README.md`](../../catalog/templates/decisions-README.md).
      - `{{paths.feedback}}` from [`templates/feedback.md`](../../catalog/templates/feedback.md), unless `feedback.mode` is `never`.
      - `.gitattributes` from [`templates/gitattributes`](../../catalog/templates/gitattributes), only if the project has none: it stores text files with LF line endings on every OS, so edits made on Windows don't rewrite whole files.
      - `.gitignore` (created if missing), appended: the [`inbox.gitignore`](../../catalog/templates/inbox.gitignore) lines if `P-inbox` is on, the private folder from step 4 if any, and each host's local-only files (its adapter's "Local-only files").
      - If `P-milestones` and a first milestone: the milestone doc from [`templates/milestone.md`](../../catalog/templates/milestone.md). In `now.md`, replace "none yet" on the **Milestone** line with a link to it.
      - If `P-milestones` or `P-ideas` is on and its folder would otherwise be empty: the folder with an empty `.gitkeep`, so `start` and `wrap` offer it as a triage home.
   4. On the user's yes, write the files. Then search every written file for `{{`: none may remain. Check `AGENTS.md` is under about 150 lines.

10. **Retrospective.** Ask three short questions: which questions were unclear? What did you override from my suggestions? What was missing? Skip if `feedback.mode` is `never`. Append one entry per point to the feedback log, process only (no names, paths, code or project details):

    ```markdown
    - YYYY-MM-DD · new-project.<step> · <plugin version> · <host> · friction|missing|unused|bug
      What happened (process only): ...
      Suggestion: ...
      Sent: no
    ```

    `<step>` is the interview step number (1–10) the point is about, or `new-project` alone if it's about the whole interview. Nothing to log is fine.

## Finish

1. **Setup commit**, after the retrospective so the feedback log goes in with it. `start` and `wrap` need a main branch with at least one commit. Not a git repository? Offer to initialise one (local only). Then, with the user's yes, make one commit of the setup files on the main branch (`chore: set up project with AIProjectSetup`, or the project's style). This is the only commit made outside a wrap (ADR 0018 in the plugin repo); push nothing. If the user declines, say that the first `start` will see the setup as uncommitted work.
2. Report in a few lines: files written, patterns on, the feedback mode, where the repository will live (and that the first wrap offers to create a missing remote), and the next step from `now.md`. Suggest starting the first real session with the `start` skill.

## Never

- Overwrite an existing file, except appending to `.gitignore`.
- Write host settings files (permission allowlists, plugin auto-enable, status line): those come from the host adapter in a later version.
- Put a keyed fact a skill reads (paths, gates, modes, patterns) anywhere but `config.yml`, or a prose answer (principle, authority, expertise, correctness, conventions) anywhere but `AGENTS.md`.
