# Changelog

Semantic versioning (plan §13). Installed copies only update when the version changes, so every release bumps `version` in `.claude-plugin/plugin.json`.

## 0.11.1 (2026-12-22)

Fixes from the first review of an unattended run. Nothing for projects to change. If a run started on 0.11.0 is still waiting for its review, its branches may each have rewritten `now.md`: expect that conflict as they merge.

- **A run's branches no longer conflict over `now.md`** (ADR 0059). Loops leave `now.md`, the milestone doc and the feedback log alone. What they'd have written goes in the run's report and each draft pull request, and the review updates the files as each branch lands.
- **The review runs in a clearer order** (ADR 0059). It works out whether the run is over before asking you, keeps your answers in the questions file until their branch is up, and finishes one branch at a time in one folder. It tells you that a yes to rework or merge a pull request also covers bringing the main branch into it.
- **Better briefs and questions.** Setting up a run now names decisions already known to be open, so you can settle them first, and looks for items that would change the same code. Parked questions list every option you might want, with an example for number rules.
- **Decision records on unmerged branches count** when the next number is picked (ADR 0059), in every session.
- **The wrap tells you more:** whether a fresh reader or the session itself checked the docs, and, if a merge is refused, that the branch's `now.md` says merged although it isn't.

## 0.11.0 (2026-12-22)

The skills can now work through a written brief with nobody at the keyboard. The script that starts one loop after another comes in a later release, so for now each loop is started by hand. Nothing is required of projects set up earlier. A project that will use unattended runs may add one sentence to the wrap section of its `AGENTS.md`: "In an unattended run, the run's brief is the yes for its own work branches, commits, pushes and draft PRs, and for nothing else." It may also add `unattended.*` keys to `.setup/config.yml`, and `Rejected` to the statuses in its decisions README.

- **Set up a run** (ADRs 0050, 0052, 0053, 0054). Ask `start` to set up an unattended run. It drafts a brief with you: the items, the limits, the commands to allow, the git identity, what the run could cost, and about how much it will finish. It won't start a new run while the last one is unreviewed.
- **A loop asks nothing** (ADRs 0051, 0053, 0058). Started from a brief, `start` picks the next item that doesn't wait on you, works on it, and wraps it as far as a draft pull request. It never merges, even if your `AGENTS.md` gives standing permission. Its commits carry an `Unattended-run:` line.
- **Your decisions wait for you** (ADR 0055). A call that's yours is parked as a question with a recommendation, and work that depends on it waits. You can hand over kinds of decision you'd rather not be asked about. Runs then decide those and list them for you to check.
- **Review a run** (ADRs 0050, 0055). The next `start` proposes the review: decisions made on your behalf first, then each question, then the draft pull requests in order.
- **New config keys** `unattended.questions_limit`, `unattended.stacking_limit`, `unattended.gate_failures`, `unattended.failed_loops` and `unattended.cost_notice`: starting values for each brief.
- **Decision records can be `Rejected`** (ADR 0058), for a proposal you turn down.

## 0.10.1 (2026-12-21)

Fixes from a trial of the new setup interview, and a way to stop the wrap asking each time. Nothing is required of projects set up earlier. If your `AGENTS.md` already says you've given standing permission to commit or merge, the wrap now honors it; delete the sentence if you'd rather be asked.

- **Standing permission for the wrap** (ADR 0057). Tell the agent that commits and merges need no yes each time, and it writes that into `AGENTS.md` with the date. Once it's on your main branch, wraps say what they'll do and carry on. Failing checks still stop them, and creating a repository, publishing or sending feedback still asks. The agent never suggests it.
- **The goldfish check shows you its whole list** (ADR 0057). It says what the check is, then gives every item the reader found, with a suggested answer. Before, items could be merged or dropped without a word.
- **The goldfish reader relies on the files alone** (ADR 0057). Claude Code passes your messages to the reader, so it's now told not to use them, and to report anything only they say as a gap.
- **The setup retrospective gets a message of its own** (ADR 0057), and suggestions you overrode are offered as feedback entries, logged only if you agree.

## 0.10.0 (2026-12-21)

A deeper setup interview, a new vision doc pattern, and an offer to set a git identity for the project. Nothing is required of projects set up earlier. Any project may add a vision doc (`docs/vision.md`, `paths.vision` in `.setup/config.yml`, a row in the doc map, a line in `AGENTS.md`), and may set a name and email for commits in the repository's own git config. `retrofit` proposes both.

- **The interview starts with your whole idea** (ADR 0056). `new-project` step 1 no longer asks for one paragraph. It asks you to describe the idea at whatever length you like, then questions it in rounds until its structure holds: a session with the product from start to end, what's wrong with what exists, the first user and an honest success test, the tensions (what an AI part may decide, where content comes from, what it costs), and v1's shape. "I don't know yet" is kept as a research item, not guessed, and you can say "enough" at any round. The later steps draft their suggestions from these answers.
- **New pattern `P-vision`** (recommended; ADR 0056). `docs/vision.md` says what the product is and does: its core loop, modes, scope, what it must never do, and the questions still open. Setup writes it from the rounds and offers it for every kind of project. `AGENTS.md` links it, and its doc-map row is checked whenever a feature changes what the product does. New config key `paths.vision`, template `vision.md`, and a guide page. On the adopt path, `retrofit` makes an existing doc that does the job its home.
- **A goldfish check before setup ends** (ADR 0056). Once the files are written, a reader with none of the interview's context reads the instructions file, `now.md`, the vision and the first milestone. It lists what a session would have to assume to take the first step. You answer each item or mark it for research, and each change is shown before it's made. This is EGM's fresh-context idea, and EGM isn't needed.
- **A git identity for the project** (ADR 0056). Before the setup commit, `new-project` shows the name and email git will commit as, and where they come from. It offers to set them for this project only, in the repository's own git config, never the global one. For a public remote it suggests the code host's no-reply address. `retrofit` offers the same, on every path.

## 0.9.1 (2026-12-18)

Fixes in `retrofit` from its live checks on two throwaway projects. Nothing for projects to change.

- **`retrofit` and your own commands** (ADR 0048): when you pick the plugin's step for a section of your instructions file, the pointer it adds now says the steps below it are your earlier record and no longer current, so the file doesn't contradict itself. A command you keep can still be offered its move to the newer host format.
- **`retrofit` on the upgrade path** (ADR 0048): when it offers a new settings file, it now asks the setup questions the project never answered (the status line, plugin auto-enable and auto-update) instead of using the defaults silently. Core patterns missing from `patterns` are no longer proposed, since they're always on.
- **`retrofit` is clearer** (ADR 0048): a rule for telling the plugin's sections of your instructions file from your own steps; work set aside for a retrofit also updates `now.md`'s active-branch line; a new `.gitattributes` comes with a note that git may show files as changed.

## 0.9.0 (2026-12-18)

The wrap now waits for a PR's checks and merges once they pass, and `retrofit` gains the fixes from its first two real runs. Nothing for projects to change. Projects on GitHub with CI may make the CI job that runs their gates a required check on the main branch and turn on "Allow auto-merge": the wrap then hands its merge to GitHub, which merges even if the session ends first (steps in the Claude Code adapter notes, "Wait for PR checks").

- **One yes takes the PR to merged** (ADR 0047). The wrap's yes now covers waiting for the PR's checks. Where the repository requires checks and allows auto-merge, it turns on auto-merge, and the required checks decide; otherwise it watches every check for up to 30 minutes and merges when they all pass. A failing check stops the merge, turns auto-merge off and leaves the PR as a draft. `start` says so when a PR that `now.md` calls merged is still open.
- **`retrofit` and your own commands:** where a project has its own start, wrap, ADR or milestone command (or instruction-file section), `retrofit` shows how it differs from the plugin's and lets you pick: the plugin's (yours moved to `.setup/archive/`), keep yours, or add named pieces of the plugin's to yours. No default.
- **`retrofit` and work in flight:** uncommitted work or a work branch no longer has to be committed first. It can be stashed, with the retrofit done on a branch from main, and `now.md` says how to get the work back.
- **`retrofit` checks more:** it offers a missing settings file on the upgrade path when `P-permissions` is on, compares the gates with the commands CI runs, and says whether the CI job is a required check. It says up front that it never writes push, PR or merge rules, and that you can add them to your personal settings file.
- **Merge guard:** `gh pr merge --help` and `--disable-auto` no longer count as a merge.
- **Host contract:** a new capability, "Wait for PR checks".

## 0.8.0 (2026-12-15)

`retrofit` keeps host settings current, and plugin auto-update becomes a setup question. Projects set up earlier with the plugin turned on for everyone may decide `permissions.auto_update` in `.setup/config.yml` (and `retrofit` then adds or leaves `"autoUpdate"` on the `aips` entry in `.claude/settings.json`): until they do, their settings override each collaborator's own auto-update setting in that project.

- **Settings check in `retrofit`** (ADR 0046): where a project has a host settings file, `retrofit` compares it with what the setup would write now: a rule missing for a check command added after setup, a read-only rule the template gained, a changed status line, auto-enable or auto-update entries that don't match their keys. Each difference is its own item you approve. It also flags an outward-facing command (push, merge, publishing…) on the allowlist and offers to remove that rule. Your own rules, `ask` and `deny` rules and personal settings stay as they are, and you can record your own rules in `permissions.allow`. The check also runs when the project is already at the installed version.
- **Auto-update for everyone, if you choose it:** a new key, `permissions.auto_update` (default `false`). When you turn the plugin on for everyone, `new-project` now asks whether everyone who trusts the folder should get each new release automatically. It warns that releases include hooks that run on each person's machine, and suggests yes for solo projects, no for shared ones. Why it matters: Claude Code uses a project's marketplace entry whole, so a project that declares `aips` without auto-update quietly turns off a collaborator's own setting. With a no, the tutorial and the Claude Code page say how each person turns it on in that project (their `.claude/settings.local.json`).

## 0.7.0 (2026-12-15)

A new skill, `retrofit`. Nothing for projects to change; projects set up earlier now get a one-line `retrofit` offer at `start`: it lists what earlier releases ask of them and anything the current setup has that they lack, and changes only what you approve.

- **`/aips:retrofit`: bring an existing project onto the plugin, or an older setup up to date** (ADRs 0044, 0045). In a project set up without the plugin, it reads the instructions file, README and docs, drafts the setup interview's answers from them (showing where each came from), and asks only what it couldn't find. It proposes the missing files, a doc map whose rows point at the docs you already have, and, in Claude Code, moving each `.claude/commands/` file to a skill (optional: the old files keep working). In a project whose `.setup/config.yml` records an older `plugin_version`, it reads this changelog for every release since, checks each item against your files, and also checks for files and sections the current setup has that yours lacks. Either way it shows one list, writes only what you approve on a work branch, tells you what changed in how you work, and hands the commit to the wrap. It never rewrites your own docs, deletes a file or touches code.
- **`start` points to it:** in a folder with work but no `.setup/`, it offers `retrofit` (an empty folder gets `new-project`); when `plugin_version` is older than the installed plugin, it says so in one line, once per installed version. `new-project` offers `retrofit` when it finds an existing setup.

## 0.6.9 (2026-12-15)

One hook fix from the 2026-12-15 practices review. Nothing for projects to change.

- **Context nudge on Mythos:** Claude Mythos models have a 1M window but aren't on Claude Code's 400K list, so they compact at their context limit. The nudge measured them against 200K, so its flags came far too early. It now uses 1M for any `claude-mythos` model; `CLAUDE_CODE_DISABLE_1M_CONTEXT` still holds them at 200K.

## 0.6.8 (2026-12-14)

Two hook fixes from the 2026-12-14 practices review. Nothing for projects to change.

- **Merge guard on Windows without Git Bash:** the guard couldn't run there, and Claude Code then blocked every `gh pr merge`, the wrap's own included. Both guard entries now set `"onFailure": "continue"` (Claude Code v2.1.295 or later): a guard that can't run lets the merge through with a `hook failed` notice, and a guard that runs still blocks a merge before the wrap. The wrap's yes is the check that always holds (ADR 0041).
- **Context nudge reads `CLAUDE_CODE_AUTO_COMPACT_WINDOW` as Claude Code does:** with 1M context turned off, or on a model with a 200K window (Opus, Sonnet and Haiku 4.5 and earlier, Claude 3), a value above 200000 now counts as 200000, so the flags come before compaction. A value below 100000 counts as Claude Code's 100k minimum, and 0 is ignored. Opus 4.6, Sonnet 4.6 (1M through `[1m]`) and models the hook doesn't recognize aren't capped (ADR 0042).

## 0.6.7 (2026-12-14)

From the first practices review run with the new refresh skill (2026-12-14). Nothing for projects to change.

- **The wrap's yes stays per session:** a go-ahead your tool remembers from an earlier session (Claude Code can again act on one you asked it to remember, such as "always push after you commit") doesn't count as the wrap's yes for committing, pushing and merging. `wrap` and `P-wrap` say so.
- **Instructions audit at milestone close:** where the host can audit instruction files (Claude Code's `/doctor prompt-audit` looks for stale rules, missing files and contradictions), the `milestone` close suggests running it next to the size check. `P-instructions` now says a host file should import `AGENTS.md`, and point to it only where the host can't import: with a pointer the agent reads it only if it decides to.
- **Claude Code page:** auto-update is off by default for third-party marketplaces such as `aips`; if `/plugin` keeps offering an old version, remove and re-add the marketplace, then install the plugin again (removing a marketplace can uninstall its plugins). The merge guard isn't a guarantee everywhere: Claude Code can drop plugin hooks in Desktop SSH sessions, and on Windows without Git Bash a failing guard blocks the merge (a fix is next). The wrap's yes is the check that always holds.
- `P-context` adds the other reason for a fresh session: a focused context answers better and costs less, even when the window is large. Links to the Claude Code plugin docs follow their move to `plugins/install`.
- The guide's home page says why to use the plugin and when you don't need it.

## 0.6.6 (2026-12-11)

- **A feedback type for "this is out of date":** when a pattern or skill contradicts current practice or a tool's current docs, the wrap can log an `outdated` entry with a `Source` line: a public page and what it says instead. `send-feedback` keeps that one public link (every other URL is still removed, and a private or tokened link turns the entry back into `friction`), and lists the kept links in its preview. On the maintainer side, such an entry is checked against its source instead of waiting for more senders to report the same thing (ADR 0039). Projects set up earlier can copy the new entry format into their feedback log's header; it isn't required, since the wrap writes entries from the installed skill.

## 0.6.5 (2026-12-10)

- **Context nudge with 1M context turned off:** with `CLAUDE_CODE_DISABLE_1M_CONTEXT` set (`1`, `true`, `yes` or `on`, in the shell or a settings file's `env`), models with a native 1M window compact at 200K. The nudge assumed 400K for them, so both flags came after compaction. It now uses 200K whenever the variable is set; `context.window` and `CLAUDE_CODE_AUTO_COMPACT_WINDOW` still win (ADR 0038).

## 0.6.4 (2026-12-09)

- **The guide has moved to https://aips.joncrenshaw.net/**. The README links the new address. Links to the old `joncrenshaw.github.io/AIProjectSetup/` address are expected to redirect, but update any you saved.

## 0.6.3 (2026-12-09)

- **Turn on auto-update:** auto-update is off by default for marketplaces other than Anthropic's, so installed copies fell behind. The tutorial and the Claude Code page now say how to turn it on once (the terminal's `/plugin` → Marketplaces → `aips`, or `"autoUpdate": true` on the `aips` entry under `extraKnownMarketplaces` in your user settings, which also works in the desktop app), and `new-project`'s closing report adds a line about it where the host has such a switch.

## 0.6.2 (2026-12-09)

From a best-practices review of current Claude Code, Codex and practitioner guidance.

- **Permissions follow your tool's permission mode.** Claude Code's terminal and VS Code sessions now start in auto mode, where a command off the allowlist goes to a classifier instead of a prompt. `P-permissions` no longer promises that push and merge always prompt: outward-facing commands are still never allowlisted, the plugin adds no `ask` or `deny` rules, and the approval is the yes the wrap asks for in chat. Your settings files don't change; to be prompted for every push in every mode, add an `ask` rule to your own settings (ADR 0036).
- **Subagents are for parallel work, long or noisy output, and fresh-eyes review**, not for saving context on their own: they cost tokens and time, and Claude Code's best-practices page now lists context protection as outdated advice. `P-context` and the `AGENTS.md` template say so. Projects set up earlier may copy the new line from `P-context`'s snippet.
- **Review findings cite their source:** the wrap's fresh-context reviewer and the `milestone` close ask for each finding to name the file plus a heading or a short quote, or to be marked "unverified" and checked before acting on it (after EGM's same rule).
- `new-project` gives a corrected reason for keeping outward-facing commands off the allowlist. The Claude Code page and adapter notes are updated: auto mode, the `SessionEnd` budget (a per-hook timeout can raise it), hook output saved in the transcript, local settings needing trust, and the fields plugin agents ignore.

## 0.6.1 (2026-12-09)

- **The guide is complete:** a tutorial that takes a first-time user from install (every route: CLI, desktop app, one-project scopes, updating) through `new-project` to a first wrap; a full "why" page for every pattern; tool pages for Claude Code, Codex (a stub until M7) and other tools; and a page on how the plugin fits with EGM. A newcomer test on the live site found gaps, now fixed (ADR 0033).
- **`wrap`:** the consistency pass's fresh-context reviewer lists the project's files from version control, not a directory listing, so files in hidden folders aren't reported as missing.
- **`new-project`:** with milestones on, it asks where later milestones will be listed and adds that roadmap row to the doc map (`P-docs`, "Rows by pattern"), so the `milestone` skill doesn't have to ask at its first planning. Projects set up earlier: the skill still asks and offers to add the row.
- `P-ideas` lists `milestone` and `start` among its skills, and `P-docs` lists `milestone`. `P-milestones`' instructions-file line says later milestones are rows in the plan or roadmap the doc map names.

## 0.6.0 (2026-12-08)

- **`milestone` skill**: runs a milestone's planning review and its close from steps. Plan mode reviews the whole remaining roadmap, every idea and the project's unsent planning feedback (so a logged planning mistake isn't repeated while waiting for a release), then writes the doc with the review in its first log line. Close mode checks the whole doc map, prunes ideas, and adds three checks: the instructions file against its size budget, skills nobody used, and skill candidates. `P-milestone-review` retires into `P-milestones`' close; `wrap` and `start` hand over to the skill (ADR 0034, #51).
- **Early push for remote-only checks:** when a check runs only remotely (CI on a pull request, a preview built from a pushed branch), the agent may push the work branch and open a draft PR before the wrap, with a yes; the wrap then finishes the same PR, and merges still happen only in the wrap. Projects set up earlier: copy the new "Finishing: wrap" line from `P-wrap`'s snippet into the instructions file to get the exception (ADR 0035, #51).
- **`start` fetches first:** with a remote, it compares the main branch with the remote's before reading `now.md`, and offers to pull if the local copy is behind, so work merged elsewhere isn't proposed again (#51).
- **Records' lists are rules:** a change that adds to a list an earlier decision record states (commands, keys, parts) marks that record partly superseded in the same change; `wrap`'s consistency pass checks it (#51).
- **`P-milestones`:** plan the close as its own last PR, after the one that proves the done-when, and keep leftover items out of the done-when PR (#51).
- The guide is published at https://joncrenshaw.github.io/AIProjectSetup/ (ADR 0033); the README links it.

## 0.5.1 (2026-12-05)

- **`P-ideas`: committing to part of an idea.** Move that part to its milestone, trim the idea file to what's left, and note where the rest went. The ideas row that `P-docs` adds to a doc map says the same.
- **Recovery reader and `start`:** the reader's report is checked against the evidence it cites before anything is filed, since a summary can distort what it summarizes. The reader's instructions now say why, and ask it to say when it's unsure.
- `P-milestones` lists the feedback keys its close step reads; `P-feedback` lists local-only files among its capabilities. The plugin's description mentions feedback sending.

## 0.5.0 (2026-12-04)

- **`send-feedback`**: sends a project's unsent process feedback upstream as one public issue. It rewrites project details into generic wording, shows the exact text, and posts only after the user approves it; without the PR host's tool it gives a prefilled issue form link. `private` mode never sends (ADR 0029).
- **Feedback offer and snooze:** `start`, `wrap` and the Claude session-start hook offer a send at the threshold (`feedback.threshold_entries` or `feedback.threshold_days`). "Not now" snoozes it until a new entry or the days rule; "never" offers `feedback.mode: private`. Unsent entries are counted only under the log's `## Entries` heading, so the format example no longer counts (#44, ADR 0029).
- **Doc map: requirements get their own starter row**, checked in the same change whenever a requirement is added or dropped, and rows may be grouped under headings past about ten. New projects get five starter rows. Projects set up earlier: copy the README row and narrow one copy to what users need installed (#44, ADR 0031).
- **Session-start hook on resume:** a resumed session's own uncommitted work from before the pause is reported as that, not as a possible missed wrap (#44).
- **`start`** checks the items `now.md` leaves to confirm at the next start before proposing the goal, and checks again whether the main branch or `now.md` changed if time passes before the first edit (#44).
- **`P-milestones`:** the planning review looks for orphaned future work wherever the plan lists it (tables of things to build, open questions, risks), and each PR's done-when says if it can only be seen after the merge (#44). A milestone's close now summarizes its process feedback into the log.
- `new-project` gitignores `.setup/local/` on every host, since tool-neutral skills write there too. The feedback issue form (`process-feedback`) is in the plugin's repository.

## 0.4.2 (2026-12-03)

- **Context nudge reads the model from the transcript** (the last real assistant message), then from the session-start record. The desktop app's `SessionStart` input has no `model`, so 0.4.1's fix didn't reach it; in an Opus 5.5 session there the flags now come near 240k and 360k, not 120k (ADR 0028).

## 0.4.1 (2026-12-03)

- **Context nudge measures against where compaction starts**, not a fixed 200k window: the model recorded at session start (near 400k for models with a native 1M window, else 200k), or `CLAUDE_CODE_AUTO_COMPACT_WINDOW`; `context.window` still overrides. Flags read "N% of the way to automatic compaction" (ADR 0027). In a 1M session the 60% flag no longer comes at about 120k.

## 0.4.0 (2026-12-03)

- **Claude hooks** (ADR 0020; quiet in projects without `.setup/config.yml`): a short status at session start; a session-end record in `.setup/local/breadcrumb.json`; summary instructions and a git snapshot before compaction, and `now.md` plus the active milestone reloaded after it; a merge guard that blocks `gh pr merge` (from the Bash or PowerShell tool) until `now.md` has changed on the branch.
- **Missed-wrap recovery:** the `aips:recovery-reader` agent reads the transcripts written since `now.md` last changed and proposes what to file; `start` uses it on Claude (ADR 0023).
- **Context nudge:** offers a checkpoint and a fresh session at `context.nudge_at` (60%) and `context.urgent_at` (90%), from the status line's record or, where no status line runs (the desktop app), the session transcript over `context.window` (ADR 0025, 0026).
- **Claude settings templates:** `new-project` writes `.claude/settings.json` (allowlist without outward-facing commands, plugin auto-enable, status line) and `statusline.sh`; `permissions` keys in `.setup/config.yml` (ADR 0024).
- Documentation standard: a doc map, as core pattern `P-docs` (ADR 0022), and three states for future work (ADR 0021).
- From the live end-to-end run (`docs/verification/m3-end-to-end.md`): the merge guard's PowerShell coverage, the nudge's transcript fallback, and a line-ending check in the hook tests.

## 0.3.0 (2026-11-30)

- **`new-project`** asks where the repository will live (`project.remote`: local, private or public) and writes a `.gitattributes` that keeps LF line endings on every OS.
- **`wrap`** offers to create a missing remote with the recorded visibility, and to add an evident check command to an empty `gates`; both only with the user's yes (ADR 0019). Every wrap now ends with the next step and a recommendation to continue in this session or start a fresh one.
- From the first `start` → `wrap` on a generated project (`docs/verification/m2-end-to-end.md`).

## 0.2.0 (2026-11-30)

- **`new-project`**: discovery interview that generates a project's setup from `catalog/templates/`, ending with a retrospective in `.setup/feedback.md` and one setup commit (ADR 0018). Steps 1 and 4 gained the distribution and privacy sub-steps from the first real run (`docs/verification/m2-end-to-end.md`).
- `.setup/config.yml` schema (`catalog/config.md`, ADR 0017); recommended patterns `P-inbox`, `P-milestones`, `P-ideas`, `P-gates`, `P-permissions`; catalog templates.
- `start` and `wrap`: shared inbox triage homes; inbox capture by saying "note: …"; `wrap` sorts project lessons from plugin feedback.
- Claude adapter: `CLAUDE.md` shim template; install, cache and local-only file notes.

## 0.1.0 (2026-11-29)

- Core skills `start`, `checkpoint`, `wrap`, `adr`, `lesson`; core pattern catalog; Claude plugin manifest (`aips`).
