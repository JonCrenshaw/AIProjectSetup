---
title: Tutorial
nav_order: 2
---

# Tutorial: your first project

This page takes you from nothing installed to a first finished session: install the plugin, set up a new project with the setup interview, then run one session from start to wrap. Each step links to the pattern page that explains why it's there; you don't need to read those to follow along.

The plugin runs in [Claude Code](hosts/claude-code.md) today, so the commands here are Claude Code's. With another tool, see [using the patterns by hand](hosts/other-tools.md). Skills are typed as `/aips:<name>`; asking in your own words ("start", "let's wrap up") works too.

## 1. Check what you need

The full list is in the README's [Requirements](https://github.com/JonCrenshaw/AIProjectSetup#requirements). In short:

- **Claude Code** with plugin support (the CLI, the desktop app's Code tab, or an IDE extension).
- **Git**, and enough git to know what you're approving: the agent runs the commands, you say yes to each wrap's commit, push and merge (unless you give a [standing permission](patterns/P-wrap.md)).
- **On Windows, Git Bash** (it comes with Git for Windows). The plugin's hooks and the optional status line are shell scripts that need it. Without it they fail with an error notice, and the skills still work, including the merge guard, which then lets merges through unchecked (the wrap's yes still holds).
- **Optional:** GitHub and its command-line tool `gh`, signed in. With it, each session ends by pushing, opening a pull request and merging it, and the plugin can create the GitHub repository for you. Without a remote, a session ends after the commit. With a remote but no `gh`, it ends after the push with a link to open the pull request yourself.

## 2. Install the plugin

The plugin and its marketplace are both called `aips`. From a terminal, add the marketplace once per machine, then install the plugin:

```
claude plugin marketplace add JonCrenshaw/AIProjectSetup
claude plugin install aips@aips --scope user
```

`--scope user` turns it on in every project. To turn it on for one project only, run the install from that project's folder with `--scope project` (shared with others through `.claude/settings.json`) or `--scope local` (only for you).

**Only the desktop app (Code tab)?** The docs don't describe a desktop menu for adding a marketplace, so type `/plugin marketplace add JonCrenshaw/AIProjectSetup` in any session. Then click **+** next to the prompt box → **Add plugins** (or **Plugins** → **Browse plugins**), pick `aips`, and choose a scope: user, this project, or local.

**Check it worked:** open a new Claude Code session, in any folder (or run `/reload-plugins` in an open one), and type `/aips:`. You should see nine skills listed: `new-project`, `retrofit`, `start`, `checkpoint`, `wrap`, `adr`, `lesson`, `milestone` and `send-feedback`. If they're missing, the install didn't take; run the commands again and read what they print.

**Turn on auto-update.** An installed plugin is a cached copy, replaced only when the plugin's version changes, and auto-update is off by default for marketplaces other than Anthropic's. Turn it on once, in either of two ways:

- **In the terminal:** run `/plugin`, open the **Marketplaces** tab, select `aips` and turn auto-update on. (The desktop app's plugin menu has no Marketplaces tab.)
- **In your settings file** (works everywhere, including the desktop app): in your user settings, `~/.claude/settings.json`, add an `aips` entry with `"autoUpdate": true` under `extraKnownMarketplaces`:

  ```json
  "extraKnownMarketplaces": {
    "aips": {
      "source": { "source": "github", "repo": "JonCrenshaw/AIProjectSetup" },
      "autoUpdate": true
    }
  }
  ```

Claude Code then refreshes the marketplace after a random delay of up to ten minutes from your first message, and the new version loads at your next launch (or run `/reload-plugins` when it says a plugin was updated) ([installing plugins](https://code.claude.com/docs/en/plugins/install.md), [plugin loading](https://code.claude.com/docs/en/plugins/loading.md), [settings reference](https://code.claude.com/docs/en/settings-reference.md)).

In a project whose own `.claude/settings.json` names the `aips` marketplace (one set up with "turn the plugin on for everyone"), that project's entry replaces yours, so put the same entry in the project's `.claude/settings.local.json` instead; it's personal and outranks the project's ([settings reference](https://code.claude.com/docs/en/settings-reference.md)). Skip this if the project chose to give everyone updates.

**Updating by hand.** `claude plugin marketplace update aips`, then `claude plugin update aips@aips`. In the desktop app, use **+** → **Plugins** → **Manage plugins**. The `claude` command needs the CLI installed; the desktop app doesn't add it to your PATH.

## 3. Set up a project

Make a new, empty folder for the project and open a Claude Code session in it (in the CLI, run `claude` from that folder; in the desktop app, pick the folder for a new session). If Claude Code asks whether you trust the folder, say yes: the settings the setup writes into the project (`.claude/settings.json`) apply only in a trusted folder. A README, a licence, a `.gitignore` or an empty git repository already there is fine; you don't need to run `git init` first. The setup is for new projects only: if the folder already has an `AGENTS.md`, a `CLAUDE.md` or a `.setup/` folder, the interview says what it found and stops. For a project that already exists, type `/aips:retrofit` instead (or `/aips:start`, which offers it): it reads what the project already has, asks only what it couldn't find, and shows every change before writing anything.

Type `/aips:new-project`. The agent interviews you one short question at a time, usually with a suggested answer. You can say "skip" to any question; a skipped answer is left out of the files.

1. **The idea, in rounds:** first, describe the project and who it's for, at whatever length you like. Then the agent questions it in rounds until its structure holds: what a session with it looks like from start to end, what's wrong with what exists, who uses it first and how you'd know it works, where wishes pull against each other (what an AI part may decide, where content comes from, what it costs), and what v1 includes. "I don't know yet" is a fine answer: it's kept as a research item, not guessed. You can say "enough" at any round. Between your description and the rounds, it asks the basics: the project's name, whether it's code, solo or shared, which AI tools will work on it, and where the repository will live: local only, a private remote, or a public one ("decide later" is fine). If the project makes something an audience will see, such as a site or an app, it also asks how that reaches people. No remote is created now; the first wrap acts on this answer, and asks again if you said "decide later".
2. **Time pattern:** most days, or bursts with weeks away? This sets how long a gap gets a recap at the next start: 14 days by default, 7 for bursty projects.
3. **Expertise:** where you're strong and where you're new.
4. **Where wrong answers would hurt:** costly or hard-to-spot mistakes, each turned into a rule the agent can check its work against, written into `AGENTS.md`. If anything sounds confidential, it asks a few privacy questions too.
5. **Who decides what:** what's your call, and what the agent should research and bring sources for ([`P-authority`](patterns/P-authority.md)).
6. **The load-bearing principle:** the one design rule that, if broken, makes the project hard to change later ([`P-principle`](patterns/P-principle.md)).
7. **Doc map:** what will need explaining, and where each kind of explanation lives ([`P-docs`](patterns/P-docs.md)).
8. **Patterns:** the twelve core patterns are always on: the instructions file, principle, authority, current state, start, saving as you go, wrap, decision records, lessons, context, feedback and the doc map. For each of the six recommended ones (notes inbox, milestones, ideas, check commands, permissions, the vision doc) it proposes on or off with a reason, and asks for your check commands if you have any. They run only at each wrap, so one may name a file you haven't written yet. It also offers a status line showing how full the conversation is. All of them: [Patterns](patterns/README.md).
9. **Feedback:** you pick a feedback mode (section 6 lists them).
10. **Generate:** your first concrete step, which becomes the next step in `docs/now.md`, and a first milestone if you have one (with milestones on, it also asks where later milestones will be listed, for the doc map). It reads back your conventions: commit message style (Conventional Commits unless you have one) and branch names, which every wrap uses. Then it **shows the full file list**. Nothing is written until you say yes; say no, or change any answer, and it adjusts the list first. Once the files are written, a reader with no memory of the interview reads them and lists what a session would still have to assume to take your first step (the "goldfish check"). The agent shows you the whole list with a suggested answer for each. You answer each one, or mark it for research, and it shows each change before making it.
11. **Retrospective:** three short questions about the interview itself, in a message of their own, logged as process feedback in the file it just wrote (skipped in `never` mode).

Last, it offers one commit of the setup files, the feedback log included, and offers to create the local git repository first if there isn't one. Before the commit it shows the name and email git will commit as, and offers to set them for this project only (in the repository's own git config, never your global one). For a public repository it suggests your code host's no-reply address, so your personal email doesn't appear in every commit. Say yes to both: `start` and `wrap` need a git repository with at least one commit. This is the only commit the plugin makes outside a wrap, and it pushes nothing. If you decline the commit, the files stay uncommitted, your first `start` reports them as uncommitted work and offers a recovery checkpoint. Decline it: those files are the setup's own, not work a lost session left behind. Your first wrap commits them.

## 4. What the files are for

Every project gets these:

| File | What it's for | Why |
|---|---|---|
| `AGENTS.md` | The instructions file: what the project is, your rules, who decides what, the load-bearing principle, how sessions start and end, conventions. The agent reads it at the start of every session. Always written, whichever tools you named. | [`P-instructions`](patterns/P-instructions.md) |
| `CLAUDE.md` | A short file that makes Claude Code read `AGENTS.md`. Other tools read `AGENTS.md` directly. | [`P-instructions`](patterns/P-instructions.md) |
| `docs/now.md` | Where the project is right now, ending in exactly one next step. Replaced at each save, never appended to. | [`P-now`](patterns/P-now.md) |
| `docs/decisions/` | Numbered decision records (ADRs), one per decision; its `README.md` holds the format. | [`P-adr`](patterns/P-adr.md) |
| `docs/doc-map.md` | For each kind of explanation, the one place it lives and which changes mean it needs checking. | [`P-docs`](patterns/P-docs.md) |
| `.setup/config.yml` | The project's facts the skills read: patterns on, paths, check commands, feedback mode, where the repository lives. | [Config keys](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/config.md) |
| `.setup/feedback.md` | A log of friction with the plugin's process, never your project. Committed with the project. Not written in `never` mode. | [`P-feedback`](patterns/P-feedback.md) |
| `.gitignore` | Created or added to: lines for the notes inbox, `.setup/local/` and Claude Code's local settings. `.setup/local/` holds the plugin's per-machine state: the hooks' record of the last session, the conversation size, a feedback snooze, and which plugin version `start` last offered `retrofit` for. | |
| `.gitattributes` | Stores text files with LF line endings on every OS, so edits on Windows don't rewrite whole files. Only added if you have none. | |

Depending on your answers, you may also get:

| File | What it's for | Why |
|---|---|---|
| `notes.txt` | A gitignored inbox for thoughts that aren't for right now. The setup doesn't create it; you or the agent do, when you first park a note. | [`P-inbox`](patterns/P-inbox.md) |
| `docs/milestones/` | One doc per milestone: goal, out of scope, and a table of PRs, each sized for one session. | [`P-milestones`](patterns/P-milestones.md) |
| `docs/ideas/` | One file per idea worth keeping but not committed to. | [`P-ideas`](patterns/P-ideas.md) |
| `docs/vision.md` | What the product is and does: a session with it from start to end, scope, what it must never do, and the questions still open. Written from the interview's first step. | [`P-vision`](patterns/P-vision.md) |
| `.claude/settings.json` | Commands the agent may run without asking (read-only ones and your check commands, nothing outward-facing), and the status line. Written if the permissions pattern is on, or if you said yes to the status line (then it holds only that). If you turn the plugin on for everyone, the setup also asks whether everyone gets each new release automatically. Later, `/aips:retrofit` proposes any rule a new check command needs, and leaves rules you added yourself. | [`P-permissions`](patterns/P-permissions.md) |
| `.claude/statusline.sh` | The status line script, if you said yes to it. | [`P-context`](patterns/P-context.md) |

## 5. Your first session

Every session follows the same shape: **start**, work, **wrap**. The next session picks up from `docs/now.md`, so nothing depends on the agent remembering the last conversation.

### Start

A fresh session is cleanest, though you can also carry on in the setup session. Type `/aips:start` (or just "start"). On Claude Code, the plugin's session-start hook has already put a short status in front of the agent, such as the branch and how old `now.md` is. It shows from the first session opened after setup; in the setup session itself, `start` runs the same checks without it. The agent then:

1. Reads `AGENTS.md`, `docs/now.md` and the active milestone doc, if there is one. If the project has a remote, it fetches first and offers to pull if your copy is behind.
2. Checks for stale state: a pull request `now.md` calls in flight that has already merged, one it calls merged that is still open (a check failed or is still running), or a gap longer than the recap setting from interview step 2 (then it opens with a three-line recap).
3. Checks for a missed wrap: commits or uncommitted changes newer than `now.md`'s last change mean the last session ended without saving. It offers a recovery checkpoint. If you accept, on Claude Code a separate agent reads the previous session's transcript and lists what it left unfiled; you choose what gets filed.
4. Offers to send process feedback if enough has built up (section 6). After a plugin update, it also says once that your setup is from an older version and offers `/aips:retrofit`, which lists what changed and proposes updates.
5. Proposes a home for each line in `notes.txt`, if there is one.
6. Proposes today's goal from the next step in `now.md` and **waits for your yes before editing anything**.

Why: [`P-start`](patterns/P-start.md).

### Work

Work with the agent on the goal you agreed, as you would without the plugin. On a first try, keep it small (a README line, one function) so you see a whole wrap soon. Things get saved as they happen, not at the end ([`P-capture`](patterns/P-capture.md)):

- A decision is made: the agent writes a decision record in `docs/decisions/` right away (`/aips:adr`). It's an ordinary file; you see it in the wrap's commit list before anything is committed.
- A lesson is learned: the agent proposes putting it where the next mistake would happen, such as a test, a skill or the instructions file, and asks before writing (`/aips:lesson`).
- A thought for later: add a line to `notes.txt` yourself, or say "note: …" and the agent appends it and carries on.
- **Save at any time** with `/aips:checkpoint`. It rewrites `now.md` and files decisions and lessons not yet recorded. It never touches git, so it's always safe. On Claude Code, the agent also offers one when the conversation is getting full ([`P-context`](patterns/P-context.md)).

### Wrap

When the work looks done, the agent offers to wrap, or you type `/aips:wrap`. Steps 1–5 only change docs. **Steps 6–10 run only after your yes**: one yes covers them all, for this wrap only (unless you've given a [standing permission](patterns/P-wrap.md) in `AGENTS.md`). When it asks, the agent lists the files the commit will hold, and, on the first wrap of a project set for a private or public remote that doesn't exist yet, names the remote it would create. "The main branch" below is your repository's default branch (`main`, or `master` in an older setup).

1. **Checkpoint:** `now.md` is rewritten to describe the state after this wrap, with exactly one next step.
2. **Consistency pass:** the change is checked against the doc map and the other docs. Anything that should have changed and didn't is listed for you to fix or explain.
3. **Notes triage:** a home for each line in `notes.txt`.
4. **Feedback:** friction with the plugin's process from this session is logged (section 6).
5. **Checks:** each check command (the `gates` list in `.setup/config.yml`, such as your test or lint command) must pass. If one fails, the wrap stops here, nothing is committed, and the failure is noted in `now.md`. No check commands yet? The wrap carries on without them, and offers to add one once your project has a test or lint command ([`P-gates`](patterns/P-gates.md)).
6. **Commit** on a new branch named by your conventions (if you're already on a work branch, it commits there), with a message in your commit style.
7. **Push.** The first wrap with no remote creates one if you chose a private or public remote, using `gh` (covered by that same yes). Without `gh`, or for a local-only project, the wrap ends here and steps 8–10 are skipped: it tells you so, and you stay on the work branch. Merging is up to you; to merge locally, `git switch main` (or your main branch's name), then `git merge <work-branch>`. (Without `gh` you can create the remote yourself, add it with `git remote add`, and the next wrap pushes.)
8. **Pull request**, opened with `gh`. Without it, you get a link to open one yourself, and the wrap ends on the work branch; merge the pull request on the website, then switch back to the main branch and pull.
9. **Merge** (squash by default, `wrap.merge_method` in the config), then delete the branch, once the pull request's checks pass: the same yes covers the wait. If your repository requires checks and allows auto-merge, the agent turns auto-merge on and GitHub merges once those checks pass, even if you close the session. Otherwise it watches every check for up to 30 minutes. A failing check stops the merge and leaves the pull request as a draft. A pull request that needs a review is left open ([ADR 0047](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0047-retrofit-fixes-and-wrap-waits-for-checks.md)).
10. **Back to a clean main branch** (projects with a remote). It reports the PR link and the next step, and suggests doing it in this session or a fresh one.

Why: [`P-wrap`](patterns/P-wrap.md).

### The next session

Open a new session (or stay in this one) and type "start" again. `docs/now.md` is the handover: the agent reads it, checks it's still true, and proposes its next step as the goal.

## 6. Where feedback goes

The plugin learns from how its process works for you. During the setup retrospective and each wrap, the agent logs friction with the *process* (a step that didn't fit, a default you overrode) in `.setup/feedback.md`, in generic wording with no names, paths, code or project details (the one link that can go out is a public page, such as a tool's docs, cited by an entry saying a pattern is out of date). It's a plain file: you can read, edit or add to it yourself.

What happens next depends on the mode you picked in the interview (`feedback.mode` in `.setup/config.yml`):

- **`threshold`** (the default): once 5 entries are unsent, or the oldest is 30 days old, `start` and `wrap` offer to send them. Answer **yes** to send, **not now** to be asked again after a new entry or 30 days, or **never**, which offers to switch to `private`.
- **`ask-every-wrap`:** every wrap with an unsent entry offers to send.
- **`private`:** logged, never sent. Suggested for employer or confidential projects. The log is still committed with the project, so it's as private as your repository.
- **`never`:** nothing is logged.

Sending (`/aips:send-feedback`) turns the entries into one issue on [this plugin's repository](https://github.com/JonCrenshaw/AIProjectSetup/issues), posted from your GitHub account. **The issue is public.** The agent shows you the exact text first and posts only after you approve it; without `gh`, it gives you a prefilled form link instead. Why: [`P-feedback`](patterns/P-feedback.md).

## What next

- **A bigger project?** Write down the design, split it into milestones, and run `/aips:milestone` to plan each one before coding it ([`P-milestones`](patterns/P-milestones.md)).
- **Designing a big feature?** See [Working with EGM](egm.md), the Elephant-Goldfish Model plugin for design reviews.
- **Curious why a step exists?** Every pattern has a page under [Patterns](patterns/README.md), including when you don't need it.
