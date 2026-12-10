---
title: Claude Code
parent: Tools
nav_order: 1
---

# Claude Code

The plugin is built for Claude Code first: every skill, the recovery agent, the hooks and the settings templates are there. This page says what works where, what the desktop app doesn't run, and what we haven't checked yet. Every behavior it states links to the note or doc page it comes from; the adapter's full answer for each capability is in [`hosts/claude/notes.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/hosts/claude/notes.md).

To install, follow the [tutorial](../tutorial.md). What you need installed is in the README's [Requirements](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/README.md#requirements).

## What the plugin adds in Claude Code

| Piece | What it does | Source |
|---|---|---|
| Skills | `start`, `checkpoint`, `wrap`, `adr`, `lesson`, `milestone`, `new-project`, `send-feedback`. Typed as `/aips:<name>`, or offered by Claude from the skill's description. | [M1 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m1-end-to-end.md) (five skills), [M2 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m2-end-to-end.md) (`new-project`), [M4 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m4-end-to-end.md) (`send-feedback`), [M5 PR 4 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/milestones/m5-guide.md#log) (`milestone`) |
| Recovery agent | `aips:recovery-reader`: after a session ended without a wrap, it reads the earlier transcripts in a fresh context and lists what they left unfiled, for you to approve. | [ADR 0023](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0023-recovery-reader.md), [recovery checks](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m3-recovery.md) |
| Session-start status | A hook prints a short status when a session starts: how old `now.md` is, signs of a missed wrap, unsent feedback, and the transcript path the recovery agent needs. | [ADR 0020](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0020-claude-hook-set.md), [ADR 0023](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0023-recovery-reader.md), [adapter notes](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/hosts/claude/notes.md) (session-start row), [M3 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m3-end-to-end.md) |
| Compaction | Before Claude summarizes a long conversation, a hook tells the summary what to keep; after, another puts `now.md` and the milestone doc back. | [M3 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m3-end-to-end.md) |
| Session-end record | A hook writes when the session ended, the branch, how many files were uncommitted and the transcript path, to `.setup/local/breadcrumb.json`. | [`session-end.sh`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/hosts/claude/hooks/session-end.sh) (its header), [M3 hook checks](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m3-hooks.md) |
| Merge guard | Blocks `gh pr merge` when `now.md` hasn't changed on the branch. It's set up for both shell tools, Bash and PowerShell. | [M3 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m3-end-to-end.md) |
| Context nudge | When the conversation passes 60% of where compaction starts, suggests a checkpoint and a fresh session at the next step boundary; past 90%, now. | [ADR 0025](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0025-two-level-context-nudge.md), [ADR 0026](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0026-context-nudge-from-transcript.md), [ADR 0027](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0027-nudge-measures-against-compaction.md) |
| Files the setup interview writes | A `CLAUDE.md` that imports `AGENTS.md`; a `.claude/settings.json` with an allowlist of read-only and gate commands (if you choose [`P-permissions`](../patterns/P-permissions.md)); a status line script that shows context usage. | [`hosts/claude/README.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/hosts/claude/README.md), [ADR 0024](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0024-permissions-keys-and-settings-templates.md) |

The hooks only remind, check or record; none sends anything anywhere. The one network call is the merge guard's read-only lookup of a PR's branch. They stay silent in any folder without a `.setup/` folder, so installing the plugin for your user account doesn't touch your other projects ([ADR 0020](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0020-claude-hook-set.md)).

## What works where

Claude Code comes as a command-line tool, a desktop app (the Code tab) and IDE extensions. Our live runs used the desktop app on Windows.

| Piece | Desktop app (Code tab) | Command line |
|---|---|---|
| Skills, recovery agent | ✅ Seen working ([M1 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m1-end-to-end.md), [M3 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m3-end-to-end.md)) | Install and `claude plugin validate` seen working ([M1 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m1-end-to-end.md)); the skills ran in the desktop app |
| Session-start status, compaction hooks, merge guard | ✅ Seen working; the merge guard was seen blocking through Bash, and its PowerShell handler is covered by tests only ([M3 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m3-end-to-end.md)) | Documented; not yet seen live here ([hook checks](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m3-hooks.md)) |
| Session-end record | ⚠️ Not written when a session is closed or archived; `/clear` writes it. Recovery works without it ([M3 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m3-end-to-end.md)). | Documented ([M0 checks](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m0-claude-code.md)); not yet seen live here |
| Status line | ❌ The desktop app didn't run it ([M3 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m3-end-to-end.md)). | Documented ([M0 checks](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m0-claude-code.md)); blank until you trust the folder ([hook checks](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m3-hooks.md)); not yet seen live here |
| Context nudge | ✅ Works from the session transcript, since there's no status line ([ADR 0026](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0026-context-nudge-from-transcript.md)) | Designed to use the status line's reading when it runs, else the transcript ([ADR 0026](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0026-context-nudge-from-transcript.md)); not yet seen live here |

**IDE extensions** and **Cowork** haven't been tried yet. Nothing on this page has been checked there.

## Things to know

- **Trust the folder.** The project's `.claude/settings.json` (its allowlist and the status line) applies only after each person trusts the folder. Turning the plugin on in project settings doesn't install it on a collaborator's machine; each person installs it ([adapter notes](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/hosts/claude/notes.md), [M0 checks](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m0-claude-code.md)).
- **Settings come from the setup interview, not the plugin.** Plugins can't ship settings or a status line, so `new-project` writes them into your project after showing you ([M0 checks](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m0-claude-code.md), [ADR 0024](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0024-permissions-keys-and-settings-templates.md)).
- **Outward-facing commands are never allowlisted.** The allowlist never includes `git push`, `gh pr merge` or `gh issue create`. In a mode that asks, Claude Code's prompt is a second yes on top of the wrap's. In auto mode, the default for terminal and VS Code sessions since v2.1.283, its classifier decides instead, and the wrap's yes is the approval. To be prompted for every push anyway, add an `ask` rule to your own settings ([`P-permissions`](../patterns/P-permissions.md), [ADR 0036](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0036-permissions-follow-host-mode.md), [permission modes](https://code.claude.com/docs/en/permission-modes)).
- **Updates.** A plugin installed from a marketplace is a copy, replaced only when the plugin's version changes, and auto-update is off by default for marketplaces other than Anthropic's. Run `claude plugin update` to pick up a new release. Each update changes one install: without `--scope`, the most specific one for the folder you run it in (local, then project, then user), and no command updates them all ([CLI reference](https://code.claude.com/docs/en/plugins/cli-reference.md)). A project with an old local-scope install kept loading it in our newcomer run (five of the eight skills showed), so if you want the plugin everywhere, keep only the user-scope install: run `claude plugin uninstall aips@aips --scope local` from each such project's folder ([M5 newcomer run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m5-newcomer.md), [adapter notes](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/hosts/claude/notes.md), [discover plugins](https://code.claude.com/docs/en/discover-plugins)).
- **Transcripts are kept 30 days** by default (`cleanupPeriodDays`). After that, recovering a missed wrap falls back to git alone ([M0 checks](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m0-claude-code.md)).
- **Instructions in `CLAUDE.md` don't steer compaction.** That's not documented as honored, which is why the plugin uses the compaction hooks instead ([M0 checks](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m0-claude-code.md)).
- **Windows.** The hooks and the status line are shell scripts that Claude Code runs with Git Bash. Without Git Bash the hooks fail with an error notice and the skills still work ([Requirements](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/README.md#requirements)). The PowerShell tool is on by default on Windows; the merge guard checks it as well as Bash ([M3 run](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/verification/m3-end-to-end.md)).

## Not checked yet

- Whether the command line's session-start input names the model (the desktop app's doesn't), and whether a resumed session keeps its session ID. Neither changes what you see; the nudge reads the model from the transcript first ([adapter notes](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/hosts/claude/notes.md)).
- IDE extensions and Cowork, as above.

Something here doesn't match what you see? That's process feedback: the plugin's [`send-feedback`](../patterns/P-feedback.md) skill sends it, or open an issue on the repository.
