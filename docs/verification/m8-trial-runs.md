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
