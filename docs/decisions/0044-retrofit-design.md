# 0044. `retrofit`: one skill, two starting points, shipped through the wrap

- Status: Accepted; amended by [0045](0045-retrofit-baseline-and-found-answers.md) (a baseline check on the upgrade path; answers found outside the instructions file are written into `AGENTS.md`)
- Date: 2026-12-15

## Context
Plan §6 lists `retrofit`: audit an existing project against the catalog and propose upgrades as a PR. M6 PRs 10–12 build it, and earlier ADRs left work for it: a doc map for projects set up earlier (0022), the "three states" step (0021), the split requirements row (0031), and host settings rebuilt from the `permissions` keys (0024). M6's design notes left these questions for this PR:

- **Two starting points that differ a lot.** A project with no `.setup/` needs most of what `new-project` writes, chosen against what the project already has. A project set up with an older plugin version needs only what changed since, and `.setup/config.yml` records that version (`plugin_version`, ADR 0017).
- **What it reuses from `new-project`** rather than copying it.
- **How it proposes.** Plan §16 says "`retrofit` proposes changes instead of applying them", and ADR 0009 allows commits only in a wrap (exceptions in ADRs 0018 and 0035, and 0037 for the refresh).
- **What it never touches.**
- **Old host commands.** Claude Code's skills docs say "Custom commands have been merged into skills. Your existing `.claude/commands/` files keep working". They say to prefer a skill for new work, and that migrating means moving `.claude/commands/deploy.md` to `.claude/skills/deploy/SKILL.md`, after which "you still type `/deploy`". On a name clash the skill wins ([skills](https://code.claude.com/docs/en/skills.md), checked 2026-12-15).
- **What the user learns at the end** (maintainer inbox, 2026-12-15): after a retrofit the user should get a summary in chat of what changed in their process and which tools they now have.

## Decision
1. **One skill, two paths** (maintainer, 2026-12-15). `retrofit` reads `.setup/config.yml` and picks a path:
   - **Adopt:** no `.setup/`, or a config with no `plugin_version` (set up by hand, or before the key existed). This path audits the project against the catalog: the core patterns, the recommended patterns whose signals the project shows, and the doc map.
   - **Upgrade:** `plugin_version` older than the installed plugin. This path reads the plugin's `CHANGELOG.md` for every release after the recorded version and lists what each one asks of existing projects. It then checks each item against the project's files, since the user may already have made a change by hand.
   - The recorded version is newer than or equal to the installed one: say so and stop. Both paths end by writing the installed version into `plugin_version`, as one of the proposed changes.
2. **Read first, ask the gaps** (maintainer, 2026-12-15). On the adopt path, `retrofit` drafts `new-project`'s answers (steps 1–9) from what the project already has: its instructions file(s), README, docs and config. It shows each draft with the file it came from, and runs a `new-project` step's questions only where it found nothing. It reuses those steps by reference (step numbers and the pattern files they read), not by copying them, so interview changes reach both skills. It suggests doc map rows the same way, from `P-docs` plus the docs that already exist. An existing doc becomes the home of its row, not a new file. Files it adds come from `new-project` step 10's templates and file list, limited to what the project lacks.
3. **Proposal, then the wrap** (maintainer, 2026-12-15). `retrofit` shows one list before writing anything: each change, its reason (the pattern, or the changelog entry), and the file it touches. The user approves all, some or none. It writes only the approved changes, on a work branch, and then offers the project's own `wrap` for the commit, push, PR and merge. There is no new exception to ADR 0009, and the change gets the wrap's consistency check and gates. A missing remote is handled as any wrap handles it (ADR 0019). `retrofit` creates the work branch, named by the project's convention, before writing. It needs a git repository with at least one commit on the main branch, since the wrap diffs against it. Without one, it says so and stops (making that first commit is the user's, not an exception to ADR 0009 like `new-project`'s, ADR 0018).
4. **Summary in chat** (maintainer, 2026-12-15). After writing and before offering the wrap, `retrofit` tells the user in chat, briefly, what changed in how they work: steps that are new to their sessions (start, checkpoint, wrap…), skills and hooks they now have, what stays as it was, and anything they declined. It goes in chat only, and is not written to a file.
5. **Old host commands: offer the host's own move** (maintainer, 2026-12-15). Where a host has an older format with a documented migration, `retrofit` offers that migration, one item per file, each approved on its own. For Claude Code that is a `git mv` of `.claude/commands/<name>.md` to `.claude/skills/<name>/SKILL.md`, content unchanged. It is optional, since the old files keep working. The formats and moves live in the host adapter's notes, so the skill stays tool-neutral.
6. **Never:**
   - rewrite or reword the project's own docs: its README, design docs, ADRs and its own text in the instructions file. It may propose added lines or sections there, shown in full. Files and sections the plugin wrote (`.setup/config.yml`, the doc map, the decisions README, the feedback log's header, the plugin's sections of the instructions file) may also be changed, each change shown as a before and after and approved on its own, as an upgrade item asks (for example, splitting a doc map row, ADR 0031).
   - delete a file. A move from item 5 keeps the file's content and history.
   - change code, CI, tests or build files.
   - write host settings without approval (PR 11 settles settings: ADR 0036's rules, and `autoUpdate`).
   - write anything outside the project.
   - commit, push or send feedback itself.
7. **The changelog is the upgrade source.** Every release entry says either "Nothing for projects to change" or what a project set up earlier must or may do. Most entries already do. `maintainer/release` makes it a rule in PR 10.
8. **Retrospective.** Like `new-project` step 11, `retrofit` asks what was unclear, overridden or missing, and logs process feedback (unless `feedback.mode` is `never`).
9. **`start` points to it** (maintainer, 2026-12-15). An installed plugin writes nothing into a project, so a project that never used it looks the same as one from before the plugin: no `.setup/`, and the hooks stay silent. `start` is where users find out:
   - **No `.setup/`, in a folder with work in it** (an instructions file, a `now.md`, docs or code; the files `new-project` accepts don't count): say the project isn't set up with the plugin and offer `retrofit`. This replaces the minimal `now.md` offer, and also covers a project that has a `now.md`. If the user declines, it carries on as before (the minimal `now.md` offer stays for that case).
   - **An empty or nearly empty folder:** offer `new-project` instead.
   - **`plugin_version` older than the installed plugin:** one line ("set up with X, installed Y; `retrofit` lists what changed"), offered once per installed version. The offered version is recorded in `.setup/local/`, as the feedback snooze is.

## Consequences
- Users get one entry point, and the project's config decides the path. `start` raises it, so a user with several projects learns which ones need it without remembering to check. A project set up by hand, or before `plugin_version` was recorded, goes down the adopt path, which also covers anything the changelog doesn't.
- `retrofit` depends on `new-project`'s step numbering and on the changelog's wording: renumbering the interview or writing a vague release entry weakens it. PR 10's tests use one throwaway project for each path.
- `catalog/config.md` lists `start` as a reader of `plugin_version`. Host adapter notes gain an "Older formats" row (Claude: `.claude/commands/`), read by `retrofit`. No new contract capability: reading notes is how skills already learn host details.
- The wrap carries retrofit's commit. On the adopt path, `now.md` is one of the proposed changes (a core file), so after approval the wrap has a state file to update.
- The parked idea `new-project-intake-depth` was looked at here as its trigger asked. Retrofit asks fewer questions than `new-project` does, so a deeper interview doesn't belong in this PR; the idea keeps its other trigger, M8 planning.
