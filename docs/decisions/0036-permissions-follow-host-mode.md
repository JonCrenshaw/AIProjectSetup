# 0036. Permissions follow the host's permission mode; the wrap's yes is the approval

- Status: Accepted; partly superseded by [0052](0052-unattended-permissions.md) (an unattended run's own settings file has deny rules); amended by [0057](0057-standing-permission-and-intake-fixes.md) (a standing permission in the instructions file also counts as the wrap's yes)
- Date: 2026-12-09
- Partly supersedes: [0024](0024-permissions-keys-and-settings-templates.md) (its reason for no deny rules, "the prompt is meant to be the approval")

## Context
`P-permissions` said that leaving outward-facing commands off the allowlist makes the tool ask before each one, so "the prompt is the approval", enforced by the tool rather than by the agent. The 2026-12-09 practices review found that this no longer holds by default in Claude Code. Interactive terminal and VS Code sessions now start in auto mode (v2.1.283 or later, on a supported model). In auto mode a command that matches no allow rule goes to a classifier, not to a prompt. By default the classifier blocks some risky actions, such as force pushes and merging unapproved PRs (plan §14, M8 research). Commands matched by an explicit `ask` rule still prompt in every mode, and deny rules still block in every mode ([permission modes](https://code.claude.com/docs/en/permission-modes), [best practices](https://code.claude.com/docs/en/best-practices), checked 2026-12-09).

Options:
1. Ship `ask` rules for push, merge, PR and issue creation and repository creation, so the host prompts in every mode.
2. Align with the host's mode: add no `ask` or `deny` rules of our own, and let the host's mode decide what prompts. The approval for git steps is the yes the wrap asks for in chat, as `P-wrap` already requires.

## Decision
Option 2 (maintainer, 2026-12-09): the plugin's default follows the host's own permission mode instead of adding prompts the host doesn't consider necessary.
- The allowlist rules stay: read-only commands and gates are allowed; outward-facing commands and local commits are never allowlisted, in templates or from `permissions.allow`. Allowlisting them would remove even the host's own check (its prompt in a manual mode, its classifier in auto mode).
- No `ask` and no `deny` rules in shipped templates. A user who wants a prompt for every push in every mode adds `ask` rules to their own settings.
- The approval for commit, push, PR and merge is the user's yes in chat, which `P-wrap` and the instructions file ask for. Where the host prompts as well (a manual mode), that prompt is a second yes, not the only one.

## Consequences
- The wrap's yes now rests on the agent following its instructions in modes where the host doesn't prompt. That is the trade the maintainer chose: the host's mode is the user's own choice about how much to be asked, and the plugin doesn't override it.
- No change to files in user projects: the settings template is the same. `P-permissions`, `P-wrap`, `new-project`'s reason, the Claude Code page and the adapter notes stop promising a prompt.
- Not checked: whether the `merge-guard.sh` PreToolUse hook (the `P-wrap` pre-command guard) still blocks in auto mode. The permission-modes page shows that a hook's prompt is still shown, but says nothing direct about a hook's deny. Check it live (M6).
- The never-allowlist rule in `AGENTS.md` (public-repo rules) stands.
