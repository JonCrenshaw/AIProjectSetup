# 0046. `retrofit` brings host settings up to the template; plugin auto-update is an interview question

- Status: Accepted; amended by [0047](0047-retrofit-fixes-and-wrap-waits-for-checks.md) (a missing settings file is offered on the upgrade path when `P-permissions` is on; step 4 also compares the gates with CI)
- Date: 2026-12-15
- Extends: [0024](0024-permissions-keys-and-settings-templates.md) (a third `permissions` key; the auto-enable entry), [0044](0044-retrofit-design.md) (point 6 left settings and `autoUpdate` to M6 PR 11; point 1's stop when up to date), [0045](0045-retrofit-baseline-and-found-answers.md) (the baseline left host settings out)

## Context
`retrofit` (ADRs 0044, 0045) never changes an existing host settings file. The adopt path offers one only where there is none, the upgrade baseline leaves settings out, and a project already at the installed version stops at once. But a project's settings drift from what `new-project` would build now: a gate added after setup has no allow rule (ADR 0024 named `retrofit` as the fix), the template's read-only set or status line command can change, and a file edited by hand can end up allowlisting an outward-facing command, which `P-permissions` forbids.

Separately, auto-update is off by default for third-party marketplaces such as `aips`. With `permissions.auto_enable` on, the Claude settings template writes an `aips` entry under `extraKnownMarketplaces` (its source only). The docs (checked 2026-12-15, verbatim: [settings reference](https://code.claude.com/docs/en/settings-reference.md), [settings](https://code.claude.com/docs/en/settings.md), [plugin loading](https://code.claude.com/docs/en/plugins/loading.md), [marketplace reference](https://code.claude.com/docs/en/plugins/marketplace-reference.md)) say:
- When more than one settings file defines a marketplace entry under the same name, Claude Code "uses the entry from the highest-precedence file whole", which "inherits none of its fields". Project settings outrank user settings; local project settings outrank both.
- Whether a marketplace auto-updates follows the first that is set: `autoUpdate` on its `extraKnownMarketplaces` entry, then the `/plugin` toggle's record, then the default.
- So in a project the template set up, a collaborator's own `"autoUpdate": true` in user settings (the tutorial's route, and the only one in the desktop app) is replaced by the project's entry, which has none. This has been true since M3.
- The entry is worth having: in a trusted folder, Claude Code clones a declared marketplace it doesn't know yet. It doesn't install the plugin; each person does. Without the entry, `/plugin` reports the marketplace as not found, and the person adds it by hand.
- A marketplace source can pin a tag or full commit SHA in `ref`, which keeps refreshes and auto-updates from moving past it (v2.1.324 or later for a SHA).

Options: no `autoUpdate` in the template (first chosen in this PR, before the replacement rule was read verbatim); drop the marketplace entry; always set `autoUpdate: true` with `auto_enable`; or ask.

## Decision
1. **Ask** (maintainer, 2026-12-15). A new key, `permissions.auto_update` (boolean, default `false`), meaningful only with `permissions.auto_enable`. `new-project` asks it right after auto-enable, with the warning that every collaborator who trusts the folder then gets each new release automatically, hooks included. It suggests yes for a solo project and no for a shared one. Yes: the template's marketplace entry carries `"autoUpdate": true`. No: the entry stays without it, and the report says how a collaborator turns updates on for themselves in that project (an `aips` entry with `autoUpdate` in their personal local project settings, which outrank the project's). The entry itself stays in either case, for the clone it gives collaborators.
2. **`retrofit` compares an existing host settings file with what `new-project` would build now**, on both paths and also when the project is already at the installed version (gates and allow rules change between releases), for each host in use whose adapter has a settings template. "Now" means from the adapter's template and the project's own answers: `gates`, `permissions.allow`, `permissions.auto_enable`, `permissions.auto_update`, and the status line where the file already has one (or the user says yes to it on the adopt path). Each difference is its own proposal item, with its reason:
   - a rule the plugin writes is missing (a read-only rule from the current template, a gate, a `permissions.allow` entry): add it;
   - a plugin-written entry or script differs from the template (the status line command or script, the plugin's own source entry): a before and after;
   - auto-enable or auto-update entries that don't match their keys (a key left out has its default): say so and offer either to change the file to match or to record the key as the file has it;
   - an outward-facing command or a local commit on the allowlist: flag it with `P-permissions`' reason and offer to remove it. It's removed only on its own yes.
   Everything else stays as it is and is listed in the summary as kept: the user's own allow rules (the user may record them in `permissions.allow`), their `ask` and `deny` rules (ADR 0036 leaves those to the user), keys the plugin never writes, and personal settings files. No settings file at all is still offered only on the adopt path.
3. The host-specific part (which entries are plugin-written, which file is personal, the precedence rule) lives in the adapter's "Permission model" row; the skill stays tool-neutral.

## Consequences
- A gate added after setup no longer prompts forever: the next `retrofit` offers its rule. Template changes reach existing projects as proposals, never silently.
- Projects that answer yes push every release to their collaborators, the risk plan §16 names; it's their explicit choice, made with the warning. A ref pin would limit it, but the template doesn't offer one: pinning means someone moves the pin for each release.
- Projects set up earlier with auto-enable override their collaborators' own auto-update without saying so. The 0.8.0 changelog entry asks them to decide `permissions.auto_update`, which `retrofit`'s upgrade path proposes.
- A new key, so a minor release.
- `retrofit` may now change a settings file, which ADR 0044's "never" list allowed only with approval; nothing about that rule changes. The removals `retrofit` can propose in a file the user may have edited are the rule `P-permissions` forbids and the plugin's own auto-enable and auto-update entries, each on its own yes. A declined removal is flagged again at the next run; nothing records the no.
