# AIProjectSetup

A plugin and guide for setting up and running projects with an AI coding agent: how to start, keep context across sessions, record decisions and lessons, finish sessions cleanly, and keep improving the setup over time.

> **Status: early (M3).** The core session skills and the setup interview install in Claude Code; hooks and settings templates are still to come. The design is in [`docs/plan.md`](docs/plan.md) and the decisions behind it are in [`docs/decisions/`](docs/decisions/).

## What it will be

- **A plugin** that holds the *process*: a setup interview for new projects, session start / checkpoint / wrap skills, decision records, lesson routing, context handling, and a feedback loop.
- **A guide** that explains the *why* behind every pattern, in plain language, including when you don't need it.
- **A pattern library and templates** that the setup interview builds from, and that you can copy by hand if your tool doesn't support plugins.

Built for Claude Code first. Skills are tool-neutral, and each tool gets an adapter under [`hosts/`](hosts/), so others (Codex, Gemini and more) can be added.

## Requirements

This is the full list. Installing each one is up to you; follow its own install guide.

**Required**

- **Claude Code** with plugin support: the CLI, the desktop app (Code tab), or an IDE extension.
- **Git**, and a working understanding of commits, branches, remotes and pull requests. The agent runs the git commands, but you approve every commit, push and merge, so you need to know what you're approving.
- **On Windows: Git Bash**, which comes with Git for Windows. The plugin's hooks (added during M3, released in 0.4.0) are shell scripts that Claude Code runs with Git Bash. Without it, the hooks fail with an error notice; the skills still work. On macOS and Linux, nothing extra: the hooks run with the system `sh`.

**Optional**

- **A remote git host and its command-line tool**, signed in (for example GitHub and the GitHub CLI, `gh`). The wrap uses it to create the remote, open the PR and merge. Without it, the wrap stops after the commit or push and gives you a compare link. A project kept local needs only git.
- **A GitHub account**, to send process feedback to this repo as issues (always with your approval).

Nothing else: no Node, Python or jq.

## Install (Claude Code)

The plugin and its marketplace are both called `aips`. You add the marketplace once per machine, then install the plugin either for every project or for one project.

### From the command line

```
claude plugin marketplace add JonCrenshaw/AIProjectSetup
claude plugin install aips@aips --scope user
```

`--scope user` turns it on in every project. To turn it on for one project, run the install from that project's folder with `--scope project` (shared through `.claude/settings.json`) or `--scope local` (only for you). Then start a new session, or run `/reload-plugins` in an open one.

### From the desktop app (Code tab)

1. **Add the marketplace once.** The docs don't describe a desktop menu for adding a marketplace. Either run the first command above from a terminal, or type `/plugin marketplace add JonCrenshaw/AIProjectSetup` in a session.
2. **Install the plugin.** Click **+** next to the prompt box → **Add plugins** (or **Plugins** → **Browse plugins**), pick `aips`, and choose a scope: user, this project, or local.
3. Open a new session in the project and type `/aips:` to check that the skills are listed.

### Updating

Installed plugins load from a cached copy, which only changes when the plugin's `version` changes. Auto-update is off for third-party marketplaces, so update by hand:

```
claude plugin marketplace update aips
claude plugin update aips@aips
```

In the desktop app, use **+** → **Plugins** → **Manage plugins**.

### Skills

- `/aips:new-project`: setup interview for a new, empty project.
- `/aips:start`, `/aips:checkpoint`, `/aips:wrap`: start, save and finish a session.
- `/aips:adr`, `/aips:lesson`: record a decision; route a lesson to where it belongs.

This is early and changing; see [`docs/now.md`](docs/now.md) for current status. Install steps follow the [Claude Code plugin docs](https://code.claude.com/docs/en/discover-plugins); check there if a menu has moved.

## Feedback

Projects set up with the plugin capture process feedback and offer to send it here as a GitHub issue, always with your approval. Feedback describes the process, never your project. Issues on this repo are public.

## License

[Apache-2.0](LICENSE)
