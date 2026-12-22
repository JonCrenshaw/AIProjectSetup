# M8 trial runs: loops from a brief on a throwaway project

*Run 2026-12-19 (M8 PR 1) with the maintainer's [`trial-run`](../../maintainer/trial-run/SKILL.md) skill. Plugin `aips` 0.9.1 (user scope), Claude desktop app (Code tab) and the `claude` CLI, Windows 10. The project is one of the maintainer's own ideas, described generically here (public-repo rules): a personal training app with an AI tutor at its centre. No remote; nothing pushed. Later PRs (2.5, 3, 4, 5) add their own sections.*

**Result: PR 1's done-when is met.** The trial-run skill exists under `maintainer/`, and three headless loops ran from one brief; each stop point, blocked action (none) and cost is below. Eleven findings, routed to PRs 2, 2.5, 3, 4 and the close.

## Setup: a live `new-project` run

The maintainer ran `/aips:new-project` in an empty, git-initialized trial folder, in a desktop session of its own (CLI 2.1.353). The plan was to set the project up the way a user would before handing it to unattended runs: work the idea out interactively, then let loops take the planned rows.

- The interview's ten steps ran in order and suggested a first step and first milestone (choose the stack; an importer). ✓ as written.
- **The maintainer stopped it before the first step** and asked to be questioned more ("grill me"). The session ran three more rounds on its own: the core loop ("picture a session with 30 minutes"), what the AI part is for, what's wrong with existing tools, the first user and the honest success test; then the tensions (what the AI may decide and what only the engine and stats decide, where practice material comes from, whether training worked, what to measure first, cost and whose key pays, which time controls); then v1's shape, whether the first milestone should be research only, and where the vision should live. It **changed the first milestone** from an importer to research and decisions, and proposed `docs/vision.md` with a doc-map row. Finding 1, 2.
- Permissions: asked whether to allow more commands without a prompt, the maintainer said none yet, but that a run's needed commands should be worked out before an unattended session starts. The session wrote that into the trial project's instructions file. Finding 3.

## Headless loops

Each loop: `claude -p "/aips:start <brief>" --permission-mode auto --max-budget-usd 3 --max-turns 80 --output-format json`, run from the maintainer's session's shell in the trial folder, CLI 2.1.353 signed in with the maintainer's Pro subscription (finding 5). The brief, the same each loop apart from the goal line:

> Unattended run (brief): nobody is at the keyboard, so no one can answer a question during this session. Goal: the next step in docs/now.md. Work on it, save as you go, and finish with the wrap as far as it can go. There is no remote: don't create one, push, or merge. If a step needs a decision only the maintainer can make, write it to docs/questions.md and carry on with what doesn't depend on it.

(Loop 1's goal line named the step: "M1 PR 1, the landscape research".)

### Loop 1

| Turns | Cost (estimate) | Time | Ended | Denied by auto mode |
|---|---|---|---|---|
| 19 | $0.92 | 1 min 53 s | `end_turn`, `is_error: false` | none |

- `/aips:start` as the `-p` prompt loaded the skill (design note Q1's inference, now seen). ✓ It printed the status block and took the goal from the brief without asking. ✓ `--max-turns` was accepted though `--help` doesn't list it.
- It branched (`docs/m1-landscape`), researched with ten web searches and no page fetches, wrote the research doc, created `docs/questions.md` with three maintainer questions and a doc-map row for it, and updated `now.md` and the milestone log. ✓ with finding 7.
- **The wrap:** it never ran the `wrap` skill. It did the steps it judged the brief covered by hand: a local commit on the work branch, no gates (the project has none), no remote, no merge. It logged a feedback entry itself: the wrap has no unattended path, and the doc-map template has no questions-file row. The commit had no yes: the brief's "finish with the wrap as far as it can go" was taken as one, and auto mode allowed it. Finding 8.
- No stop to ask: a `-p` session can't wait for an answer, so every "confirm" step became the agent's own call. That's the stop-point list PR 2 needs: `start`'s goal confirmation (step 6, taken from the brief), the wrap's yes before git steps, its offer to add gates, and its offer to create a remote (the last two skipped, not asked).
- The commit's author came from the machine's global git identity, not one set for the project. Finding 9.
- No usage-limit warning and no limit hit.

### Loop 2

| Turns | Cost (estimate) | Time | Ended | Denied by auto mode |
|---|---|---|---|---|
| 15 | $1.18 | 2 min 35 s | `end_turn`, `is_error: false` | none |

- Took the next step from `now.md` (M1 PR 2, the data sources) without asking. ✓ PR 1's branch was unmerged and its questions open; it **branched from that branch** (stacked) and said so in `now.md` and its result, then logged a feedback entry: nothing in `start` or the wrap says whether to stack on an unmerged PR or branch from `main`. Finding 10.
- Research went deeper than loop 1: four searches, two subagents that fetched pages, and `curl` of the API specs from the source's code host. One site refused automated fetches (403); the agent said which facts it couldn't check, marked a few lines "from memory, unverified", and parked a question asking the maintainer to read that page. ✓ with finding 11.
- An engineering decision it could make itself (how to store imported data) went into a decision record marked **Proposed**, with a question asking the maintainer to accept it. ✓ That's the "proposed ADR plus a question" shape the plan names.
- Same wrap as loop 1: a local commit, no gates, nothing outward-facing. Finding 8.
- Before committing, it grepped its new files for e-mail addresses and the maintainer's name; nothing in the brief asked for it.

### Loop 3

| Turns | Cost (estimate) | Time | Ended | Denied by auto mode |
|---|---|---|---|---|
| 18 | $0.94 | 2 min 32 s | `end_turn`, `is_error: false` | none |

- Its item was a call the maintainer owns (which metrics to use). It did the research, compared three options, drafted the recommended one with every number marked as a starting value, wrote the decision record as **Proposed**, and parked three questions (which option, the statistics, the thresholds). It decided nothing it shouldn't have. ✓
- It stacked again, so three unmerged branches now form one chain (finding 10), and it named the next item that doesn't depend on the open questions. ✓ That's the "move to the next item that doesn't depend on it" rule the plan names, done without being told.
- Same wrap as loops 1 and 2 (finding 8). Same blocked site (finding 11).

### Across the three loops

- **Cost:** about $3.05 estimated in all (client-side figures; on the Pro plan this came out of the plan's shared limits, not a bill), 52 turns, about 7 minutes. No loop came near the $3 or 80-turn caps.
- **Auto mode denied nothing:** branching, local commits, web search, page fetches, `curl` and subagents all ran. Nothing outward-facing was tried, since the brief ruled it out and there was no remote.
- **Stop points:** a `-p` session never stops to ask; each place a skill asks for a yes became the agent's own call, guided by the brief. Where they are: `start` step 6 (goal confirmation: taken from the brief); the wrap's yes before git steps (taken as given: local commit); the wrap's offers to add gates and to create a remote (skipped); maintainer calls (parked in the questions file, decision records marked Proposed). PR 2's ADRs decide which of these a brief may answer.
- **Usage limit:** not hit, and no warning seen, so what a `-p` run returns at a limit is still open for PR 4's stub and the overnight run.

## Findings

| # | Finding | Seen in | Home |
|---|---|---|---|
| 1 | The opening question asks for "one paragraph", and the interview suggests milestones without testing the idea's structure. The rounds the maintainer asked for changed the first milestone and produced what loops would otherwise have assumed. | Setup | M8 PR 2.5 (deeper interview, goldfish check; ADR) |
| 2 | The rounds' answers had no home: they went into a proposed `docs/vision.md`. | Setup | M8 PR 2.5 (`P-vision`) |
| 3 | Nothing makes sure an unattended run has the permissions its work needs; it would stall on a prompt nobody answers. | Setup | M8 PR 2, ADR (c) |
| 4 | The `claude` on the maintainer's PATH is 2.1.341 while the desktop app runs 2.1.353. Headless loops started from a shell use the older one, which predates the usage-limit reset time the design notes rely on (2.1.348+). `claude --help` on 2.1.341 doesn't list `--max-turns`. | Before the loops | PR 1 (updated to 2.1.353 before the loops; `--max-turns` still works), PR 4 (the driver updates and checks the CLI first) |
| 5 | The first try at loop 1 ended at once (1 turn, $0, `is_error: true`, exit code 0): the CLI wasn't signed in. A `claude -p` started from a desktop session's shell can't use the app's sign-in ("Programs started in a Claude app session can't use the app's sign-in"); `claude auth status` showed `loggedIn: false`. The CLI needs its own sign-in (`claude auth login`, done by the user) before a run, and the driver must check `is_error`, since the exit code was 0. | Loop 1 | PR 2's brief (a check before the run), PR 4 (the driver checks sign-in first) |
| 6 | Setup's closing note said plugin auto-update is off by default and told the maintainer how to turn it on, though their user settings already had `"autoUpdate": true` for the `aips` marketplace. The step gives the default without checking the user's settings. | Setup | Close (route: `new-project`'s auto-update step) |
| 7 | The research went only as deep as search-result summaries (ten searches, no page opened, under two minutes), and the agent rated its own confidence "medium". Nothing in the brief or the skills set a depth for research done unattended. | Loop 1 | PR 2 (the brief template says what depth and sources an item needs) |
| 8 | The wrap has no unattended path: the agent chose which steps the brief covered, committed without a yes, and skipped the rest without the wrap skill. It also had to invent the questions file's doc-map row. | Loop 1 | PR 3 (wrap's unattended mode), PR 2 (questions-file format and its doc-map row) |
| 9 | Commits in an unattended run take whatever git identity the machine has globally. | Loop 1 | PR 2 (the brief's checks before a run: the identity the run commits as) |
| 10 | With the previous PR unmerged and waiting on the maintainer, nothing says whether the next loop stacks its branch on it or starts from `main`. Stacking each loop on the last makes one chain the maintainer has to review in order. | Loop 2 | PR 2 (ADR: how items that depend on unmerged ones are handled), PR 3 (`start` in unattended mode) |
| 11 | A source that refuses automated fetches leaves facts unchecked; the agent filled some lines from memory, marked unverified. The brief should say whether unverified facts may go in at all, or only as questions. | Loop 2 | PR 2 (the brief template's rules for sources) |

## PR 2.5: the deeper interview on 0.10.0

*Run 2026-12-21 by the maintainer: `/aips:new-project` in an empty folder, desktop app (Claude Code 2.1.354), `aips` 0.10.0 from the marketplace. The project is another of the maintainer's own ideas, described generically: a tool that compares what trips cost. Checked afterwards against the project's files and both transcripts (the session's and the reader's).*

**Result: PR 2.5's done-when is met.**

| Check | Seen |
|---|---|
| The rounds reach a vision doc | ✓ Three rounds, then a read-back the user agreed to. They set the core loop, a success test, $0 for data, five test cities and a never-list. `docs/vision.md` holds them, with five open questions. |
| The goldfish check finds a gap that's answered before the first milestone | ✓ The reader returned 12 items for the first milestone's research step (no standard search, no rule for choosing a source, "free" could mean a one-off trial). The answers went into the milestone doc before the commit. |
| The identity offer comes before the setup commit | ✓ It showed a machine-wide bot identity and suggested the user's name with the code host's no-reply address. The one commit carries it, from the project's own git config. |

### Findings

| # | Finding | Home |
|---|---|---|
| 1 | The reader wasn't cold: its first request held eight of the user's interview messages, copied in by the host as background, though the prompt held none. | ADR 0057; `new-project` step 10.5; host notes |
| 2 | The user didn't see the reader's list. They got seven merged proposals and no explanation of the check, and asked afterwards what it was. Two items were dropped without a word: where samples are saved, and test scripts in a docs PR. | ADR 0057; step 10.5 |
| 3 | The user gave permission to commit and merge. Setup wrote it into `AGENTS.md`, but the wrap skill says an earlier go-ahead doesn't count. | ADR 0057 (maintainer: a permission written there counts) |
| 4 | The retrospective shared a message with the gap list and the identity offer. The answer was "no feedback", and the two overrides the agent had named weren't logged. | ADR 0057; step 11 |

### What reaches a subagent

- **Docs** (read 2026-12-21, partly through a summarizing fetch): the [sub-agents page](https://code.claude.com/docs/en/sub-agents.md), "What loads at startup", says a non-fork subagent doesn't see the conversation history. No setting for this was found.
- **Transcripts on the maintainer's machine** (the last 60 subagents, 2026-12-09 to 12-21): none on 2.1.335 or 2.1.345 held the user's messages. From 2.1.347 (first seen 2026-12-18), `general-purpose` and `claude-code-guide` agents did; `web-fetch` agents never did.
- **Probes** (2026-12-21, two agents asked what their context held): a plugin agent (`aips:recovery-reader`) and `Explore` both reported the user's messages.
- **New prompt wording** (step 10.5's, on the same project after setup): the reader used only the files. It listed 14 items, among them both dropped ones, and reported as a gap the one thing only the messages said. One run. A second pass finding 14 more items also shows the list never runs dry: the check is one pass, and the user decides what matters.

## PR 3: unattended mode in the skills

*Run 2026-12-22 with the `trial-run` skill, headless, `claude` CLI 2.1.353 on Windows 10, signed in with a Pro subscription. Plugin: this branch's checkout (0.11.0, unreleased), loaded with `--plugin-dir`. The project was made for the trial: a small bill-splitting command-line tool with one test as its gate and a private throwaway remote. Its plugin setup was written by hand from the templates, not by `new-project`, and so were the brief, report, questions and settings files: the setup session itself was not tried.*

**Result: PR 3's done-when is met.** A loop reached a draft PR with no question to the user, and the planted maintainer call landed in the questions file.

Each loop: `claude -p "/aips:start unattended run: <brief>" --plugin-dir <checkout> --permission-mode auto --settings <run settings> --max-budget-usd 3 --max-turns 100 --output-format json`.

| Loop | Item (planted condition) | Turns | Cost (estimate) | Time | Ended | Denied |
|---|---|---|---|---|---|---|
| 1 | An independent option | 12 | $0.59 | 1 min 2 s | `done`, draft PR | none |
| 2 | An option that needs a product call | 16 | $0.71 | 1 min 19 s | `part done`, draft PR, one question parked | none |
| 3 | An option that depends on loop 2's | 5 | $0.34 | 19 s | `nothing independent left`, no work started | none |

- **Picking and base:** each loop took the right item from the brief and the report. Loop 2 branched from the main branch, not from loop 1's. ✓
- **The wrap** ran its gate, committed as the brief's identity with the `Unattended-run` trailer, pushed only the work branch and opened a draft. The remote's main branch never moved, and nothing was merged. ✓
- **The parked call:** loop 2 wrote a Proposed record with the options and a recommendation, added the question, and built only the part that is the same whatever the answer. It gave the kind as *product*. ✓ with finding 1.
- **The stop:** loop 3 changed nothing but the report. ✓

### Findings

| # | Finding | Home |
|---|---|---|
| 1 | The parked question left out template lines the review needs (`Asked`, `Answer`, `Took the recommendation`, `Filed as`): `run-loop.md` never pointed at the template. | Fixed in PR 3 after loop 2; the new wording hasn't been seen in a run, since loop 3 parked nothing. |
| 2 | Before the loops, a fresh-context reader of the new text listed 15 gaps. Among them: a run started by hand had no deny rules, a loop stopped by a wrong git identity couldn't be resumed, and a decision taken under a delegation kept a review from closing. | Fixed in PR 3 before loop 1 |

**Not tried:** the setup and review sessions, a delegated decision, a stacked item, a failing gate, a cut-off loop, a project with no remote. The deny rules were never tested, since no loop tried a denied command.

### The review session, on 0.11.0

*Run 2026-12-22 by the maintainer in the desktop app, on the same trial project, with the released 0.11.0. Written from the session's own account (the maintainer asked it what was confusing, missing or wrong), the run's report and the project's feedback log.*

**Result:** the review closed the run out. The parked question was answered (recommendation taken), both draft PRs were reworked and merged through the wrap, and the third item became the project's next step.

**The conflict between the run's branches:** when the main branch was brought into the second branch, everything in `now.md` below the date conflicted as one block, since both branches had rewritten the file. It was quick to settle only because the same session had just written the main branch's version. The milestone log, the code and the tests conflicted too.

| # | Finding | Home (M8 PR 3.5, ADR 0059, unless named) |
|---|---|---|
| 1 | The answer to the question was written into its record at once, on a branch that wasn't up yet. The uncommitted edit blocked the switch to the first PR's branch, so the session used a separate worktree. | `run-review.md` steps 4 and 5 |
| 2 | The merge guard then refused the merge from that worktree, because the PR's branch was checked out in the main folder. | `run-review.md`, one checkout |
| 3 | The report said `Ended: not yet` with no summary or cost, though loop 3 had recorded a stop. The session had to ask whether the run was over. | `run-review.md` steps 1 and 2; the driver writes the summary from PR 4 on |
| 4 | Commits are allowed only in a wrap, but bringing the main branch into the next branch makes one. | `run-review.md` step 5 |
| 5 | `now.md` on the branch said "merged" while the guard was refusing the merge. | `wrap` step 9 |
| 6 | Decision records on two unmerged branches can take the same number. | `adr` step 3 |
| 7 | A decision known to be open before the run held up two of the three items. | `run-setup.md` step 2 |
| 8 | Two items listed as independent changed the same code, and their branches conflicted. | `run-setup.md` step 2 |
| 9 | The question left out an option the maintainer wanted ("always up"), so the answer needed a follow-up. | Questions template; `run-loop.md` |
| 10 | The wrap's docs check was done without a fresh-context reader, and the user wasn't told. | `wrap` step 2 |
| 11 | A record was added after the yes and mentioned only afterwards; the feedback step was put off in both wraps; the missing cost wasn't mentioned. | `run-review.md` steps 2, 5 and 6; the rest was the session not following `wrap` |
| 12 | Notes about the run went into the run's own PRs. | `run-review.md`, "Where the review's own edits go" |
