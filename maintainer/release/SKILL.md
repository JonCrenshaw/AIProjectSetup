---
name: release
description: Maintainer only, not shipped. Prepare a plugin release on the current branch. Picks the version, writes the changelog entry covering everything since the last release (citing ADRs and feedback issues), bumps every manifest and runs the version check. Use at a milestone's end, from triage-feedback, in the wrap of a refresh PR, or when the maintainer asks for a release. The wrap ships it.
---

# Release

The release steps that `triage-feedback`, a refresh PR's wrap and a milestone's end share (plan §10, §13; ADR 0030, ADR 0037). This skill edits files on the current branch. It never commits, tags, pushes or merges: the wrap that follows does the git steps, with the maintainer's yes.

## Steps

1. **What's unreleased.** Find the last release: the commit that last changed `version` in `.claude-plugin/plugin.json` (`git log -G'"version"' -- .claude-plugin/plugin.json`; `-G`, not `-S`, since a bump doesn't change how many `"version"` strings there are). List every commit on `main` since then, plus this branch's changes. Sort them into user-visible changes (a skill, pattern, template, hook, config key or behavior in a user's project) and repo-only ones (this repo's docs, tests, milestone records). Only user-visible changes go into the changelog.
   - Nothing user-visible: say so and stop. No release is needed.

2. **Version.** Semantic versioning, from the current version:
   - **Minor** (0.x.0 before 1.0): a new skill, pattern, hook or config key, or a change existing projects must act on (`retrofit` will propose it).
   - **Patch** (0.x.y): fixes and wording, with nothing for projects to change.
   - **1.0 and later:** a change that breaks existing projects is a major bump. The maintainer decides when 1.0 comes.
   Propose the version, say why in one line, and let the maintainer change it.

3. **Changelog entry.** In `CHANGELOG.md`, add a section above the previous release: `## X.Y.Z (YYYY-MM-DD)`. Match the earlier entries:
   - One bullet per user-visible change, the most important first, leading with the change in bold where it's a headline feature.
   - Each bullet says what changed for users and why, in plain words. Cite the ADR (`(ADR 0030)`) and every feedback issue it acts on (`(#N)`), so senders can see what came of their feedback (plan §10, "Close the loop").
   - Cover everything from step 1, not only the change that prompted the release.
   - **Say what projects must do.** The entry's lead line says either "Nothing for projects to change" or names each change a project set up earlier must or may make, with the file it touches. `retrofit`'s upgrade path reads these lines to propose upgrades (ADR 0044), so a vague entry means a missed upgrade.
   Show the entry and let the maintainer edit it.

4. **Bump.** Set `version` to the new version in `.claude-plugin/plugin.json` and in every other manifest that carries one: the ones `scripts/check-version.sh` checks. Also update the version placeholder in `.github/ISSUE_TEMPLATE/process-feedback.yml` (a hint, not checked).

5. **Check.** Run `sh scripts/check-version.sh`. It must pass. If it doesn't, fix the mismatch it names; don't change the script to make it pass.

6. **Hand over.** Say what changed (version, changelog entry, files), and that the wrap commits it. If the release closes feedback issues, list them for the PR body (`Closes #N` for an issue fully acted on). Commenting on or closing any other issue is outward-facing: propose it, and do it only with the maintainer's yes.

## Never

- Commit, tag, push, merge or publish: those are the wrap's steps, with a yes.
- Release with a failing version check, or with a changelog entry that leaves out a user-visible change.
- Edit an earlier release's changelog entry. A mistake in one is corrected in the next entry.
