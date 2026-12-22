# Project plan: AI project setup plugin

*Status: draft plan, 2026-11-29. Nothing built yet. Name: **AIProjectSetup** (public GitHub repo). Plugin ID: `aips` (ADR 0016).*

---

## 1. What this is

A reusable, shareable way to set up and run a project with an AI coding agent. It comes from what worked (and didn't) across several earlier AI-assisted projects, updated with current practices.

It ships as **one GitHub repo** that is three things at once:

1. **A plugin** installed into the AI tool. It holds the *process*: how to set up a project, start and end sessions, record decisions and lessons, handle context, and send feedback.
2. **A guide** on GitHub Pages. It holds the *why*: a plain-language explanation of each pattern, what problem it solves, and when you don't need it. It doubles as the tutorial for new users.
3. **A template and pattern library.** The plugin's setup interview builds a project from it, and anyone on an unsupported tool can copy from it by hand.

### Goals

- **Generic.** It works for any project and assumes nothing about the user's domain, stack or skill level. Project-specific knowledge is *drawn out by questions*, not baked in.
- **Low friction.** Good habits happen without the user having to remember them, and the user still approves anything outward-facing.
- **Claude first, built so other tools can be added.** It is fully built out for Claude Code (and Cowork where it applies). The structure makes adding Codex, Gemini and others a matter of filling in an adapter.
- **Self-improving.** Two inputs keep it current: a recurring best-practices refresh, and structured feedback from every project set up with it.
- **Explainable.** Every pattern links to a page explaining why it exists, so a new user can understand the setup and not just copy it.

### Non-goals

- Replacing design-stage tooling. The Elephant-Goldfish Model (EGM) plugin, an open-source Google project, already covers idea → spec → fresh-context review well. We recommend and integrate with it instead of rebuilding it (see §12).
- A static template that gets copied once and drifts. The process stays in the plugin and is versioned; only project *facts* are written into the project.
- Polished support for non-Claude tools in v1. Those adapters start as stubs.

---

## 2. Key decisions (seed ADRs)

These were decided in the planning session. Each becomes an ADR in `docs/decisions/` during M0.

| # | Decision | Why |
|---|---|---|
| 1 | **Plugin, not a GitHub template repo** | Process updates reach every project from one place, and a template freezes on copy (earlier projects copied from each other have drifted apart). A plugin can run a discovery interview; a template can't. |
| 2 | **The process lives in the plugin; project facts live in the project** | One generic `wrap` can serve every project by reading project-specific details (gates, extra places to record things) from the project's own files. Domain checks (e.g. a data-leakage audit) stay as project-local skills. |
| 3 | **One repo: plugin, guide and templates** | Single source of truth. The guide is published from `docs/` via GitHub Pages, with this repo's internal docs excluded; catalog files name their guide page, and the plugin points users at the site (ADR 0033). |
| 4 | **Skills are tool-neutral; each tool gets an adapter under `hosts/`** | Claude is fully built out. Adding a tool means meeting `hosts/CONTRACT.md`, not rewriting skills. |
| 5 | **Claude first, other tools second** | That's where the user works most. OpenAI support is confirmed possible (EGM does it), so it's deferred, not ruled out. |
| 6 | **Discovery interview over a fixed template** | The highest-value parts of each existing project (the load-bearing principle, who is the authority on what, domain correctness checks) can't be templated, only drawn out by asking. |
| 7 | **Start small; add patterns only when needed** | Generalizes the existing rule "don't add a doc or skill until the pattern has happened twice." New projects start with a small core and add modules when the need shows up. |
| 8 | **Save as you go; the wrap is a tidy-up, not the only save point** | A missed wrap then costs only tidiness, not context. |
| 9 | **The wrap is tied to shipping** | Commit, PR and merge happen only inside `wrap` (except an early draft push for a check that runs only remotely, ADR 0035; merges always), so the consistency check and notes triage always run before work reaches `main`, whether or not the user says "wrap." |
| 10 | **Lessons go where the next mistake would happen, not into a gotchas file** | Passive lessons files collect too much and are never read when they'd help (seen in practice). Lessons get routed to tests, skills, code or instructions. |
| 11 | **Process feedback is captured automatically and sent with approval** | Capture is local and silent. Sending is raised by `wrap` and session start and approved by the user, so it doesn't depend on anyone remembering a command. |
| 12 | **Recommend EGM for design work instead of rebuilding it** | It is well-tested, multi-tool, and complementary to what we build. |
| 13 | **Public repo, named AIProjectSetup** | Easy sharing and install, public feedback issues, free Pages and Actions. Private would make iterating and collecting feedback much harder. The risks this brings are handled in §16. |
| 14 | **Feedback describes the process, never the project** | Issues are public. `send-feedback` generalizes and redacts, the user previews every send, and sensitive projects (e.g. work repos) can use a private-only mode. |

---

## 3. Repo layout

```
<repo>/
├── .claude-plugin/             # Claude manifest + marketplace (repo root = plugin root; points into hosts/claude/)
├── README.md                   # what this is, install in 2 commands, link to guide
├── CLAUDE.md                   # imports AGENTS.md, plus Claude-specific notes
├── AGENTS.md                   # this repo's own working agreements (tool-neutral)
├── CHANGELOG.md                # each entry cites the feedback issue or refresh PR behind it
├── skills/                     # TOOL-NEUTRAL process: one folder per skill, SKILL.md each
│   ├── new-project/
│   ├── start/
│   ├── checkpoint/
│   ├── wrap/
│   ├── adr/
│   ├── lesson/
│   ├── milestone/
│   ├── retrofit/
│   └── send-feedback/
├── catalog/                    # the pattern library
│   ├── patterns/               # one file per pattern, stable ID, see §5
│   ├── config.md               # .setup/config.yml schema: every key, default, reader (ADR 0017)
│   └── templates/              # files the interview builds from (now.md, ADR format, instruction-file sections…)
├── hosts/
│   ├── CONTRACT.md             # what every adapter must provide (see §7)
│   ├── claude/                 # FULL adapter
│   │   ├── hooks/              # hooks.json + scripts, see §8 (manifest "hooks" field points here)
│   │   ├── agents/             # subagent definitions (manifest "agents" field lists each file; ADR 0016)
│   │   ├── templates/         # CLAUDE.md shim; settings.json (allowlist, plugin auto-enable, status line) and statusline.sh: written INTO projects by skills (plugins can't ship settings)
│   │   └── notes.md            # how Claude Code provides each CONTRACT.md capability (feature + file)
│   └── codex/                  # STUB in v1: manifest + list of gaps against CONTRACT.md
├── maintainer/                 # NOT shipped in the plugin: used only in this repo
│   ├── refresh-practices/      # the practices refresh (ADR 0037)
│   ├── sources.md              # what the refresh reads (ADR 0037)
│   ├── triage-feedback/
│   ├── trial-run/              # trying a skill on a throwaway project (M8 PR 1)
│   └── release/
├── docs/                       # GitHub Pages site = the guide; internal docs below are excluded from it (ADR 0033)
│   ├── _config.yml             # Pages config: theme, navigation, the excluded internal docs
│   ├── CNAME                   # the guide's domain (GitHub Pages)
│   ├── index.md                # landing page: what this is, where to start
│   ├── tutorial.md             # a first-time user's path: install, setup interview, first session
│   ├── egm.md                  # how the plugin fits with EGM (§12)
│   ├── patterns/               # one "why" page per pattern (mirrors catalog/patterns)
│   ├── hosts/                  # one page per tool (what works where), plus using the patterns by hand
│   ├── decisions/              # this repo's own ADRs
│   ├── milestones/             # one doc per milestone: goal, scope, PR table
│   ├── ideas/                  # parked ideas, one file each
│   ├── verification/           # tool behavior checked against docs, with dates
│   ├── doc-map.md              # this repo's own doc map (P-docs)
│   ├── now.md                  # this repo's own current state
│   └── plan.md                 # this file
├── scripts/                    # version check (check-version.sh, a gate), link check (check-links.sh, CI), cited pages (cited-pages.sh, the refresh's dependency list), later packaging and skill lint
├── tests/                      # hook tests (tests/hooks/), script tests (tests/scripts/), triage dry-run file (tests/maintainer/); the run.sh files are gates
└── .github/
    ├── ISSUE_TEMPLATE/process-feedback.yml
    └── workflows/              # CI (ci.yml): the gates and the link check; skill lint in M7
```

**Files the plugin writes into a user's project:**

```
<project>/
├── CLAUDE.md / AGENTS.md       # generated from interview; lean (~150 lines target)
├── docs/now.md                 # current state snapshot
├── docs/doc-map.md             # where each kind of explanation lives (P-docs)
├── docs/decisions/             # ADRs
├── docs/milestones/            # if the milestone pattern is enabled
├── docs/ideas/                 # if enabled
├── notes.txt                   # scratch inbox (gitignored), if enabled
└── .setup/
    ├── config.yml              # setup record (plugin version, patterns, remote), feedback preference, thresholds, gates
    ├── feedback.md             # process feedback log (committed; it's about the process, not secrets)
    ├── archive/                # the project's own commands that retrofit replaced, moved with history (ADR 0047)
    └── local/                  # per-machine state, gitignored, any host: breadcrumb, context nudge state, feedback snooze, retrofit offer record
```

---

## 4. Session lifecycle

```
            ┌──────────────── session start ─────────────────┐
            │ start skill (or SessionStart hook on Claude):  │
            │  • load instructions file, now.md, active      │
            │    milestone doc                               │
            │  • staleness (remote ahead? merged? >2 wks?)   │
            │  • missed-wrap check → offer recovery wrap     │
            │  • feedback threshold → offer to send          │
            │  • not set up or older setup → offer retrofit  │
            │  • triage notes inbox                          │
            │  • confirm session goal                        │
            └────────────────────────────────────────────────┘
                                 │
            ┌──────────────── during work ───────────────────┐
            │ SAVE AS YOU GO (instructions-file rule):        │
            │  • decision made → ADR or ADR stub now          │
            │  • lesson learned → `lesson` routes it (§6)     │
            │  • state change → one-line now.md update        │
            │ CONTEXT HYGIENE (§9):                           │
            │  • parallel / noisy / review → subagents        │
            │  • step boundary + long session → offer         │
            │    checkpoint + fresh session                   │
            │  • before compaction → summary instructions     │
            └────────────────────────────────────────────────┘
                                 │
            ┌──────────────── finishing ─────────────────────┐
            │ Claude OFFERS wrap at natural stopping points  │
            │ (work looks done, or user signals "done").     │
            │ wrap = checkpoint → consistency pass → notes   │
            │ triage → feedback capture → gates → commit →   │
            │ PR → merge → clean main.                       │
            │ Merge guard: no merge without the wrap steps.  │
            └────────────────────────────────────────────────┘
                                 │
            ┌──────────────── session end ───────────────────┐
            │ SessionEnd hook (Claude): write breadcrumb      │
            │ (time, branch, git status, transcript path)     │
            └────────────────────────────────────────────────┘
```

---

## 5. Pattern catalog

Each pattern is one file in `catalog/patterns/` with a matching guide page in `docs/patterns/`. Every pattern has:

- **Stable ID** (e.g. `P-now`). Feedback, config and changelog entries all refer to it.
- **What / Why / When you don't need it**
- **Tier:** `core` (every project), `recommended` (most projects), or `optional` (add when needed)
- **Tool-neutral implementation:** an instruction-file snippet and template files
- **Host implementations:** what each adapter adds (hooks, settings)
- **Signals to add it:** what in a project means it's time to turn it on

Initial catalog, drawn from earlier projects plus this session's decisions:

| ID | Pattern | Tier | Notes |
|---|---|---|---|
| `P-instructions` | Lean project instructions file | core | Project context, load-bearing principle, authority split, conventions. Checklists move into skills. |
| `P-principle` | Load-bearing principle | core | E.g. "configuration is data, not code"; "the engine never knows about the UI". Drawn out by the interview. |
| `P-authority` | Who is the authority on what | core | E.g. "the AI researches the domain rules; the user's judgment is ground truth for taste." |
| `P-now` | `now.md` current-state snapshot | core | Replace, don't append; exactly one next step. |
| `P-start` | Session start ritual | core | Includes staleness recap after long gaps and the post-merge check. |
| `P-capture` | Save as you go | core | The rule that makes a missed wrap cheap. |
| `P-wrap` | Wrap tied to shipping | core | Includes checkpoint. Gates read from `.setup/config.yml`. |
| `P-adr` | Decision records | core | Append-only; supersede, never rewrite. |
| `P-lessons` | Lessons go where the mistake would happen | core | Replaces gotchas.md (§6). |
| `P-context` | Context hygiene | core | §9. |
| `P-feedback` | Process feedback capture | core | §10. Opt-out at setup. |
| `P-docs` | Documentation standard (doc map) | core | Each kind of explanation has one home and a "check when"; the wrap checks each change against the map, and milestone close checks all of it. [ADR 0022](decisions/0022-doc-map-core-pattern.md). |
| `P-inbox` | Scratch notes inbox | recommended | `notes.txt`; add by saying "note: …"; triaged at start, cleared at wrap. |
| `P-milestones` | Milestone planning docs | recommended | Doc before the work starts. PRs sized to finish in one session. Planning review and close run by the `milestone` skill (ADR 0034). |
| `P-ideas` | Ideas parking lot | recommended | One file per idea not yet committed to; committed work goes in a milestone. Reviewed at milestone planning, pruned at close. |
| `P-gates` | Local gates mirrored in CI | recommended | Code projects. |
| `P-permissions` | Permission allowlist template | recommended | Leaves outward-facing commands *off* the list on purpose. |
| `P-vision` | Vision doc | recommended | `docs/vision.md`: core loop, modes, scope, what the product must never do. Written at setup from the interview's rounds; checked when a feature changes what the product does. Added in M8 PR 2.5 ([ADR 0056](decisions/0056-deeper-intake-and-vision.md)). |
| `P-design-review` | EGM design stage | optional | Install EGM; use for features that need a spec. Not built; an idea: [`ideas/pattern-design-review.md`](ideas/pattern-design-review.md). |
| `P-domain-audit` | Domain correctness audit skill | optional | E.g. a data-leakage check, sourced reference fixtures, a proofreading pass. The interview names it as available later. Planned for M10 (§14); was idea `pattern-domain-audit`. |
| `P-milestone-review` | Milestone-close review | retired | Its checks (instructions file size, unused skills, skill candidates) are part of `P-milestones`' close, run by the `milestone` skill ([ADR 0034](decisions/0034-milestone-skill-retires-milestone-review.md)). Never had a pattern file; the ID isn't reused. |
| `P-costs` | Cost tracking | optional | Track API and hosting spend. Planned for M9, Project records (§14). |
| `P-worktrees` | Parallel-session hygiene | optional | Clean up leftover worktrees from parallel sessions. Not built; an idea: [`ideas/pattern-worktrees.md`](ideas/pattern-worktrees.md). |
| `P-unattended` | Unattended runs | optional | One brief, many loops of start → work → wrap with no one driving each session; draft PRs by default, merges only if the user enables them. A setup session before each run and a review session after it; delegated kinds of decision. Pattern file written in M8 PR 2 (ADRs 0049–0055; 0058 and 0059 since); built in M8 (§14; doc: [`milestones/m8-unattended-runs.md`](milestones/m8-unattended-runs.md)). |

The optional patterns keep their IDs (the interview names them as "available later"), but building each one is an idea until a milestone takes it on (M3.5 planning review, ADR 0021).

---

## 6. Shipped skills

All are tool-neutral SKILL.md files. They refer to *capabilities* ("run a fresh-context reviewer", "the project instructions file"), never to one tool's tool names.

| Skill | Invoked by | Does |
|---|---|---|
| `new-project` | user | The discovery interview (below), then generates the setup. Ends with a setup retrospective that goes into `.setup/feedback.md`. |
| `start` | user, or the session-start hook | §4 start steps. Includes **recovery wrap** when the last session ended without one. Offers `retrofit` in a project with work but no `.setup/`, and once per installed version when `plugin_version` is older (ADR 0044). Unattended runs: sets one up, runs one loop from its brief, and reviews a finished one, from supporting files (ADR 0058). |
| `checkpoint` | Claude freely, before compaction (by instruction), inside wrap | Updates `now.md` and files notes. **No git.** Safe and cheap. |
| `wrap` | offered by Claude; user says yes | checkpoint → consistency pass → notes triage → feedback capture and offer to send → gates (offers to add a check if none) → commit → push (offers to create a missing remote) → PR → merge → clean `main` → next step, with a recommendation to continue here or in a fresh session. If a gate fails: stop, leave the PR as a draft, record it in `now.md`. In an unattended run it ends at a draft PR and the loop's report entry (ADR 0051). |
| `adr` | Claude while working | Creates a numbered ADR or ADR stub. |
| `lesson` | Claude while working | Checks a lesson against the bar, then routes it (below) and proposes where it goes. Never writes silently. |
| `retrofit` | user | One skill, two paths, chosen from `.setup/config.yml`: **adopt** (no `plugin_version`) drafts `new-project`'s answers from the project's own files and asks only the gaps; **upgrade** lists what the changelog asks of projects since the recorded version, plus a baseline check against the current setup's files. Shows every change with its reason, writes only the approved ones on a work branch, summarizes in chat what changed in how the user works, then offers `wrap` for the commit and PR. Offers the host's own migration for older formats (Claude: `.claude/commands/` → skills). Compares an existing host settings file with the current template and proposes each difference; adds or removes auto-update only to match `permissions.auto_update`. Never rewrites the project's docs or deletes files ([ADR 0044](decisions/0044-retrofit-design.md), [0045](decisions/0045-retrofit-baseline-and-found-answers.md), [0046](decisions/0046-retrofit-host-settings-and-auto-update.md)). |
| `milestone` | user, start (when the goal is planning or closing a milestone), wrap (the milestone's last PR) | **Plan:** the planning review (roadmap, orphans, ideas, unsent planning feedback), then the doc with the review in its first log line. **Close:** whole doc map pass, ideas pruned, instructions file size, unused skills, skill candidates, feedback summary, recorded in the last log line. No git (ADR 0034). |
| `send-feedback` | user, or offered by wrap / session start at the threshold | Strips project details, shows the text, creates one GitHub issue (or gives a prefilled form link or text to paste; ADR 0029). |

### `new-project` interview

1. **The idea, in rounds:** the whole idea first, at whatever length; then the basics (name, code or not, solo or shared, which AI tool(s)); then rounds of questions until the structure holds: the core loop, what's wrong with what exists, the first user and the honest success test, the tensions (what an AI part may decide, where content comes from, cost), and v1's shape. "I don't know yet" becomes a research item. The later steps draft from these answers, and they fill `docs/vision.md` (`P-vision`; [ADR 0056](decisions/0056-deeper-intake-and-vision.md)). For public-facing work: end format, channels and access (deferring is fine; open options are recorded). Where the repository lives (local, private or public remote), which the first wrap uses to offer creating the remote.
2. **Time pattern:** steady or bursty. Bursty turns on staleness recaps and smaller milestone sizing.
3. **The user's expertise:** where they're strong, where they're new. This decides where Claude explains as it goes and where it can be brief.
4. **Where wrong answers would hurt:** drafts the correctness principles and names `P-domain-audit` as available later. If the answers suggest confidential material, a privacy sub-step sets where it lives, how it's marked and what must never leave it.
5. **Who is the authority on what:** drafts `P-authority`.
6. **The load-bearing principle:** "What's the one design rule that, if broken, makes this hard to change later?" Claude suggests candidates if the user isn't sure.
7. **Doc map:** "what will need explaining later, and where should it live?" Suggests rows by project shape (code, non-code, data-heavy) on top of the five starter rows; the user decides ([ADR 0022](decisions/0022-doc-map-core-pattern.md), [ADR 0031](decisions/0031-doc-map-requirements-row.md)).
8. **Patterns:** proposes core plus recommended ones based on the answers; the user confirms.
9. **Feedback preference:** ask when it's worth sending (the default), always ask during wrap, or never.
10. **Generate:** the instructions file, `now.md`, the vision doc if `P-vision` is on, `.setup/config.yml`, the doc map, the decisions README, the first milestone doc if any, `.gitattributes` (LF line endings), enabled pattern files, permission template, project-local auto-enable of the plugin. (The host settings files come from each host adapter's templates when `P-permissions` is on; step 8 asks their questions and records the `permissions` keys; ADR 0024.) Then a **goldfish check**: a fresh-context reader gets only the written files and lists what a session with no memory of the interview would have to assume; the user sees the whole list and answers each item or marks it for research (ADRs 0056, 0057).
11. **Retrospective:** "Which questions were unclear? What did you override? What was missing?" The answers go to `.setup/feedback.md`. Then the one setup commit (ADR 0018), so the log goes in with it, after an offer to set a git identity in the project's own config (ADR 0056).

### Lesson routing (replaces gotchas.md)

**The bar:** a lesson is recorded only if it (a) cost real time or caused a bug, (b) is likely to happen again, and (c) isn't already obvious from the code or docs.

**Where it goes, in order:**
1. Can it be enforced? → test / lint rule / CI check / hook
2. Is there a skill for this kind of task? → edit that skill
3. Is it about one part of the code? → code comment, that folder's README, or a rule scoped to those files
4. Is it a repeated multi-step instruction? → skill candidate (noted in `now.md`)
5. Is it a rule for the whole project? → instructions file (rare)
6. Otherwise → drop it, or park it in the inbox (triaged at start and wrap) or as an idea file

---

## 7. Host adapter contract (`hosts/CONTRACT.md`)

Each adapter documents how it provides each of these capabilities, or what it does when the tool can't:

| Capability | Claude adapter (v1) | Fallback if the tool lacks it |
|---|---|---|
| Install / manifest | `.claude-plugin/` plugin + marketplace | Copy templates by hand |
| Instructions file name | `CLAUDE.md` (imports `AGENTS.md` content) | `AGENTS.md` / `GEMINI.md` |
| Local-only files | `.claude/settings.local.json`, `.setup/local/` (hook state) | Nothing extra to gitignore |
| Run a skill | Plugin skills (`/aips:<skill>`) | Paste the skill text as a prompt |
| Fresh-context subagent | Plugin `agents/` | Ask the user to open a new session with a handover prompt |
| Session-start event | `SessionStart` hook | `start` skill + instruction to run it |
| Session-end event | `SessionEnd` hook → breadcrumb | Git state only |
| Pre-compaction event | `PreCompact` hook → summary instructions; `SessionStart` (compact) → reload | Instruction: checkpoint at step boundaries |
| Post-compaction event | `SessionStart` (compact) → reload state | Instruction: reread `now.md` if context feels thin |
| Context usage visible | Status line | None; rely on step sizing |
| Transcript access | Local transcripts (retention-limited) | Recovery from git only |
| Pre-command guard | `PreToolUse` hook on merge | Instruction only |
| Wait for PR checks | `gh pr checks --watch` in the foreground; `gh pr merge --auto` where the repo requires a check (ADR 0047) | Leave the PR open and say so; the user merges once checks pass |
| Permission model | `settings.json` allowlist templates | Tool-specific or none |
| Unattended loop | A POSIX sh driver running `claude -p` once per loop with `--settings` and caps (M8 PR 4; ADR 0049) | None: `P-unattended` isn't offered |
| Persistent memory | Auto memory; note what goes there vs in docs | Docs only |

Adding a tool means copying `hosts/codex/` as a starting point, filling each row, and listing the gaps on the guide's per-tool page.

---

## 8. Claude adapter details

**Hooks** (all of them only remind, check or record; none sends anything outward):

| Hook | Behavior |
|---|---|
| `SessionStart` (startup/resume/clear) | Injects a short status: how old `now.md` is, whether the last session ended after `now.md` last changed and left uncommitted files or later commits (missed wrap → offer recovery), unsent feedback count against the threshold, and this session's transcript path for the recovery reader ([ADR 0023](decisions/0023-recovery-reader.md)). |
| `SessionStart` (compact) | Reloads `now.md` and the active milestone doc after compaction. |
| `PreCompact` | Prints instructions for the compaction summary (keep the current step, unfiled decisions and lessons, files changed) and a short git snapshot. A command hook can't run the `checkpoint` skill (ADR 0020). |
| `SessionEnd` | Writes `.setup/local/breadcrumb.json`: time, branch, transcript path, and a minimal git summary. Must finish within the ~1.5 s budget. |
| `PreToolUse` on `gh pr merge` | Blocks the merge if `now.md` hasn't been updated on this branch and tells Claude to run the wrap steps. |
| `UserPromptSubmit` | Two flags on context usage (from the status line's record, or the session transcript where no status line runs, against where compaction starts): past 60% suggests checkpoint and continue fresh at the next step boundary; past 90% suggests it now. Each speaks once per climb; thresholds in `context.*` ([ADR 0025](decisions/0025-two-level-context-nudge.md), [0026](decisions/0026-context-nudge-from-transcript.md), [0027](decisions/0027-nudge-measures-against-compaction.md)). |

Runtime, files, the quiet-when-not-set-up rule and the off switch: [ADR 0020](decisions/0020-claude-hook-set.md).

**Other pieces:**
- **Agents:** a fresh-context reviewer (for ADRs, milestone docs, the wrap consistency pass), and a recovery reader that summarizes a previous transcript into things to file (`aips:recovery-reader`, M3 PR 6; it picks transcripts by time, [ADR 0023](decisions/0023-recovery-reader.md)).
- **Settings templates** (plugins can't ship settings, so `new-project` / `retrofit` write these into the project with approval): allowlists for read-only and gate commands, plus `permissions.allow` (ADR 0024); no `ask` or `deny` rules, and no local commits. Outward-facing commands (`gh issue create`, `gh pr merge`, `gh repo create`) are deliberately *not* allowlisted, so the host's own check stays in place; the host's permission mode decides whether they prompt, and the wrap's yes is the approval (ADR 0036). Project settings also auto-enable the plugin for collaborators (`enabledPlugins`, `extraKnownMarketplaces`; collaborators must trust the folder), and, only if asked for, auto-update it (`permissions.auto_update`, ADR 0046).
- **Status line** (also a template, offered with core `P-context`, ADR 0025): shows `context_window.used_percentage` and records it for the nudge.
- ~~Compaction instructions in `CLAUDE.md`~~: not documented as honored (M0 verification). Compaction is handled by the summary-instructions-before / reload-after hooks instead.

**Wrap offer:** the instructions file and the `wrap` skill description tell Claude to *offer* the wrap when work looks finished or the user signals they're done. It never runs git steps without a yes, given at the wrap, as a standing permission in the instructions file (ADR 0057), or by an unattended run's brief (ADR 0051).

---

## 9. Context handling

The principle: **nothing important exists only in the conversation.** Then compaction or a fresh session costs almost nothing.

1. **State on disk all the time** (`P-capture`).
2. **Steps sized for one session** (milestone docs list them).
3. **Parallel work, noisy output and fresh-eyes review go to subagents**, and only summaries come back (not to save context alone: practices review 2026-12-09).
4. **Prefer a fresh session to compaction at step boundaries.** Claude offers "checkpoint and continue fresh" when a step finishes in a long session.
5. **Automation on Claude:** the pre-compaction summary instructions, the post-compaction reload, the status line, and a nudge at around 60% usage. A status line can't inject context, so the nudge needs a workaround (e.g. the status line writes the % to a file that a prompt-submit hook reads); designed in M3.
6. **Other tools:** items 1–4 still work as plain instructions.

---

## 10. Feedback loop

There are two loops, and they stay separate:

- **Project loop** (inside each user project, never leaves it): lessons routed to where the next mistake would happen (§6), ADRs, `now.md`, inbox triage. It improves *that project's* instructions, skills, tests and docs.
- **Plugin loop** (back to this repo; the rest of this section): process feedback captured in the project, sent upstream with approval, triaged into catalog changes. It improves the plugin for every project. Its other input is the best-practices refresh (§11).

`wrap` feeds both, so it sorts each item: about this project → lesson; about how the plugin's process worked → feedback entry.

**Capture (local, silent):**
- the `new-project` retrospective
- `wrap` notes process friction: instructions the user had to repeat, skills never used, plugin defaults overridden, confusing steps
- the milestone-close review adds a summary

Each entry in `.setup/feedback.md` records: pattern ID, plugin version, tool, type (`friction` / `missing` / `unused` / `bug` / `outdated`), a description of the process (not the project), and a suggestion. An `outdated` entry (the process contradicts current practice or a tool's docs) also gives a public source link and what the page says (ADR 0039).

**Raise (automatic):**
- `start` and `wrap` offer to send when there are 5 or more unsent entries or the oldest is 30 days old or more (configurable). In `ask-every-wrap` mode, `wrap` also offers whenever there's at least one.
- The Claude session-start hook raises the same offer, which covers sessions that never wrap.
- "Not now" snoozes it, per machine, until a new entry is logged or `threshold_days` pass. "Never" sets `feedback.mode: private` (ADR 0029).

**Send (approved):** `send-feedback` rewrites project details into generic wording, shows the exact final text, and creates **one** issue on the source repo (the plugin manifest's `repository`), laid out like the `process-feedback.yml` issue form. Without `gh`, it gives a prefilled form link, or the form link and text to paste when the link would be too long. The user is told the issue will be public. `gh issue create` is never allowlisted. Details: ADR 0029.

**Ingest (maintainer side, in this repo only):**
- `triage-feedback` reads open `process-feedback` issues (an unlabeled tool-made one only once the maintainer accepts it by adding the label, ADR 0030), groups them by pattern ID, weighs the evidence (three or more projects skipping a pattern → candidate for demotion; something repeatedly added by hand → candidate for a new pattern) and drafts catalog changes as a PR. An `outdated` entry isn't counted: its source is checked the way `refresh-practices` checks a cited claim, and one confirmed report is enough (ADR 0039).
- It shares the change pipeline with `refresh-practices`: proposal → PR → changelog entry citing issues → version bump. The last two are the `release` maintainer skill (ADR 0030).

**Close the loop:** changelog entries cite issues, and update notes say what changed and why.

---

## 11. Best-practices refresh

- **The [`refresh-practices`](../maintainer/refresh-practices/SKILL.md) maintainer skill** reads the sources in [`maintainer/sources.md`](../maintainer/sources.md), compares them with the catalog, and proposes changes as a PR. Sources come in two groups. *Upstream*: Claude Code release notes and docs, the AGENTS.md and Agent Skills specs, Codex and Gemini CLI docs. *Practice*: Anthropic engineering, the EGM repo, and a few practitioners. Each source has a cadence: every run, monthly, or per new volume. Design: [ADR 0037](decisions/0037-practices-refresh-design.md).
- **Upstream changes that break us:** every run rereads each doc page the repo cites, from a list a script gathers from the citations themselves (not a hand-kept list). It checks that the claim next to each link still holds. A changed or missing claim becomes a finding naming every file that cites it, since the citing file stands for the feature.
- **Retirement check:** every run also gives each pattern a verdict (keep, thin or retire): does a host feature now do its job? Thin and retire are proposals with a quoted source. A pattern is retired only if every supported host does its job, and only through an ADR ([ADR 0040](decisions/0040-refresh-retirement-check.md)).
- **The PR:** a dated record (`docs/verification/practices-review-YYYY-MM-DD.md`: finding, source, how sure, action, pattern IDs, risk to existing projects) plus the drafted changes, as a draft PR. The run edits Markdown only. Changes to hooks, CI, settings templates, manifests and scripts are described, not made. The maintainer approves each finding and merges through a wrap; `release` runs there if user-facing files changed.
- **Scheduled:** a cloud scheduled task (formerly "routine") runs it on the 1st and 15th of each month (about every 14 days; cron has no 14-day interval) on a `claude/refresh-YYYY-MM-DD` branch and opens the draft PR. This avoids slowing every session. Its setup lives in `hosts/claude/notes.md`.
- **On open:** this repo's session start (`AGENTS.md`, step 3) checks `last-reviewed` in `docs/now.md` and suggests a review if it's more than 14 days old. No hook does this: the session-start hook ships to every project, and `last-reviewed` is a fact about this repo only (the load-bearing principle).

---

## 12. Relationship to EGM

For users, the guide page [`egm.md`](egm.md) explains how the two fit; this section is the design.

- **Recommended** for the design stage (`P-design-review`). Once that pattern is built ([`ideas/pattern-design-review.md`](ideas/pattern-design-review.md)), the interview offers to install it for code projects with significant features.
- Our `adr` and milestone docs **link to** EGM design docs (`docs/designs/`) instead of duplicating them.
- We adopt EGM's core idea, **fresh-context review**, in our own places: the wrap consistency pass and ADR review.
- No forking or vendoring. If EGM changes, `refresh-practices` picks it up.

---

## 13. Distribution and versioning

- **Claude:** `claude plugin marketplace add JonCrenshaw/AIProjectSetup` then `claude plugin install aips@aips`. Cowork via marketplace or ZIP upload.
- **OpenAI (later):** shared `skills/` plus root `plugin.json` (Agent Plugins format) and `.agents/plugins/marketplace.json`. First via `codex plugin marketplace add`; public directory submission (ZIP, verified identity, review; no hooks allowed) only if it's worth it.
- **Semantic versioning.** `scripts/check-version.sh` keeps the version in sync across manifests and the changelog: a wrap gate, also run by CI (`.github/workflows/ci.yml`, ADR 0030, ADR 0033), which runs every gate in `.setup/config.yml` plus the link check. Every release has a changelog entry.
- Each project's `.setup/config.yml` records the plugin version it was set up with; `retrofit` uses that to suggest upgrades.

---

## 14. Milestones

Sized so each PR can be finished in one session.

| M | Name | Contents | Done when |
|---|---|---|---|
| **M0** | Bootstrap | git init, GitHub repo, this repo's own lean `CLAUDE.md` / `now.md`, ADRs 0001–0015 (§2 decisions plus the plugin-root decision from verification), folder layout. Verify the open technical questions (§15) with the docs before building on them. | Repo pushed; verification notes recorded. |
| **M1** | Core skills + Claude manifest | Catalog format, core patterns written, skills `start` / `checkpoint` / `wrap` / `adr` / `lesson`, Claude plugin manifest. | Installs locally; works end-to-end on a throwaway project. |
| **M2** | Setup interview | `new-project`, templates, `.setup/config.yml`, retrospective capture. | A fresh project generated from the interview, with feedback captured. |
| **M3** | Claude hooks | Session start/end, pre-compaction, merge guard, recovery wrap, status line, settings templates. Paused after PR 5 for M3.5. Done 2026-12-03, released as 0.4.0. | Missed-wrap recovery demonstrated; merge guard blocks as designed. |
| **M3.5** | Documentation standard | Taken up before M3 finishes because it's load-bearing (maintainer, 2026-12-01). Documentation is planned from the start, thorough, easy for an agent to read, and checked for staleness, in every project kind (code and non-code) and in this repo. Each project keeps a doc map (kind of explanation → home → when to check it): a new core pattern `P-docs`, filled by a `new-project` question that suggests rows by project shape (data-heavy: data models, a semantic layer from the start, every table and column described), and checked by the wrap's consistency pass. `project.kind` doesn't change. Named M3.5 so M4–M7 keep their numbers (ADRs refer to them). Doc: [`milestones/m3.5-documentation.md`](milestones/m3.5-documentation.md). | A generated code and non-code project each have a doc map; a wrap catches a change that skips a mapped home; this repo follows its own map. Any fundamental problem found is fixed or scheduled before M3 resumes. |
| **M4** | Feedback loop | `send-feedback`, issue form, thresholds/snooze, the Claude session-start feedback line, maintainer `triage-feedback` with the release steps it shares with M6 (changelog citing issues, version bump, version-sync check, §13). Doc: [`milestones/m4-feedback-loop.md`](milestones/m4-feedback-loop.md). Done 2026-12-05, released as 0.5.0 (done-when) and 0.5.1 (close). | One real feedback issue sent and triaged into a PR. |
| **M5** | Guide | GitHub Pages site, tutorial, one "why" page per pattern, per-tool pages (Claude Code in full, a Codex stub). Pages follow the M3.5 documentation standard. Say early that the plugin is built mainly for GitHub (PR, issue and feedback steps use it; other hosts get a compare link or text to paste). Also, from the planning review: minimal CI (link check plus the existing gates) and a `milestone` skill that runs planning and close, absorbing `P-milestone-review`. Doc: [`milestones/m5-guide.md`](milestones/m5-guide.md). Done 2026-12-09, released as 0.6.0 (mid-milestone, with the `milestone` skill) and 0.6.1 (close). | A newcomer can install and set up a project using only the guide. |
| **M6** | Refresh + retrofit | `refresh-practices` + scheduled routine; `retrofit` (including proposing doc homes and a doc map, M3.5, and bringing an existing project's permission allowlist and host settings up to date with the current templates, with approval: maintainer, 2026-12-09); run retrofit on earlier projects built without the plugin. **Watch for upstream changes that break what we rely on** (maintainer, 2026-12-07): the refresh re-reads every doc page that `docs/verification/` notes, ADRs and hook header comments cite, and flags a change against the features that depend on it, ideally before users notice. How those dependencies are listed: citations gathered from the files by a script, each claim checked against its page (ADR 0037). First case: the Claude context nudge's table of auto-compact defaults by model family (ADR 0027), since Anthropic can set a different window for future models; record today's check (400K window, compaction near 367K on native 1M models) as a verification note then. **Sources** (maintainer, 2026-12-09): write `maintainer/sources.md` (§11) as the refresh's first piece, starting from the candidate list in the [2026-12-09 practices review](verification/practices-review-2026-12-09.md); the refresh also rechecks the open questions in `hosts/claude/notes.md`. From the planning review (2026-12-09): an `outdated` feedback type that routes to the refresh's source check, and the guide moved to its own domain. Doc: [`milestones/m6-refresh-retrofit.md`](milestones/m6-refresh-retrofit.md). | First refresh PR merged; at least one existing project upgraded. Done 2026-12-18, released as 0.6.2 to 0.9.0 and 0.9.1 (close). |
| **M8** | Unattended runs | Doc: [`milestones/m8-unattended-runs.md`](milestones/m8-unattended-runs.md) (planned 2026-12-18; its design notes answer the questions below). Committed 2026-12-08 (maintainer), from a discussion of overnight runs the same day. A new optional pattern `P-unattended`: hand the project to an agent for hours (say, overnight) with one written brief. The agent runs start → work → checkpoint → wrap itself once per loop, with no one driving each session. Parts: a brief template (goal, scope, what not to touch, stop conditions: loops, budget, gates failing twice); an unattended mode the existing skills respect (`start` takes the next step from the brief and `now.md` without asking; a decision the maintainer owns becomes a *proposed* ADR plus a line in a questions file, and the run moves to the next item that doesn't depend on it); a morning report; the loop driver under `hosts/<tool>/`, so skills stay tool-neutral. **Merging** (maintainer, 2026-12-08): by default the run stops at a draft PR on a work branch, and the PR is where the maintainer reviews. A run may merge only if the user enabled it, either by a question asked when the run is set up or by choosing a separate mode with its own rules. Which of the two is a design question; the ADR comes with the design. Order (maintainer, 2026-12-08): after M6 and **before M7**, since overnight runs matter more than Codex support; it keeps the number M8 so references to M7 stay valid (as M3.5 did). After M6 so the refresh is already watching upstream changes (these features change fast; routines are a research preview). The cost of going before M7: the unattended capability enters `hosts/CONTRACT.md` with only one host behind it, so name it by what it does, not by Claude's mechanism, and M7 checks it against Codex. **Design questions, to research at planning:** (1) a fresh session per item, as Anthropic's long-running harness post does (progress file, a feature list where later runs only flip `passes`, one feature per run), or one session kept going by a Stop hook, as the "Ralph Loop" plugin does; (2) whether a new ADR supersedes ADR 0035 (an early push and draft PR, merges only inside the wrap), and how it fits the rule never to allowlist outward-facing commands in shipped templates (likely answer: isolate the environment instead of loosening the template); (3) whether the milestone table needs a status column a script can read, or `now.md`'s single next step is enough of a feature list; (4) weekly quota checks as a stop condition: pause a run once weekly usage passes a set percentage, maybe with thresholds that depend on how far into the usage week it is (maintainer note, 2026-12-09). (5) whether to define subagents (repeatable agent instructions for specific tasks) for unattended runs, or more widely; the maintainer leans no (inbox, 2026-12-11). Research so far (subagent, 2026-12-08; recheck the pages before building): `claude -p` with `--max-turns`; permission modes `auto` (a classifier reviews each action; by default it blocks force push, merging unapproved PRs and deploys), `dontAsk`, and `bypassPermissions`, which the docs limit to containers or VMs; the Bash sandbox doesn't run on native Windows (WSL2 does); ways to run it: `/loop`, cloud scheduled tasks, formerly routines (they push to `claude/` branches by default, but only GitHub rules restrict which: ADR 0037), GitHub Actions, the Agent SDK. Before building anything, loop a few runs from a brief on a throwaway project and see where the current skills stop for a yes. Related idea: [`ideas/pattern-worktrees.md`](ideas/pattern-worktrees.md). **Added 2026-12-19** (maintainer, from M8 PR 1's trial): unattended work depends on setup, so M8 also deepens `new-project`'s interview (rounds before the first milestone, a fresh-context check for what a run would have to assume) and adds `P-vision` (`docs/vision.md`); M8 doc, PR 2.5. | An overnight run on a throwaway project finishes at least two PR-table rows from one brief, parks the maintainer's calls instead of guessing, and leaves draft PRs and a morning report; with merging enabled, it merges only what passed the wrap. |
| **M7** | Second host | Codex adapter: fill in the contract, root manifest, install docs, the full Codex guide page (M5 ships a stub). Skills lint in CI: no host tool names in `skills/` or `catalog/` (§16). With it, two §16 mitigations no milestone owned (M6 planning review, maintainer, 2026-12-09): a CI check that hooks touch nothing outside the project and `.setup/`, and tagged releases users can pin to (a tag step in the `release` maintainer skill). **Rescope at planning** ([practices review 2026-12-09](verification/practices-review-2026-12-09.md)): Codex now has hooks (session start and end, before and after compaction, a pre-tool guard), `SKILL.md` skills, subagents and permission rules, and accepts Claude-compatible plugin manifests, so start by mapping what it already provides against `hosts/CONTRACT.md` rather than building workarounds. Its docs moved to `learn.chatgpt.com`. The [practices review 2026-12-14](verification/practices-review-2026-12-14.md) (finding 15) re-read the hooks page verbatim and adds: Codex sets `CLAUDE_PLUGIN_ROOT`, hooks need the user's trust again after a script changes, there's no `if` on the pre-tool guard, and Codex can import a Claude Code setup. Try that import on a project set up with aips before building an adapter. **Costs** (maintainer, 2026-12-19, from M8): research how Codex bills unattended and headless use (plan limits, API keys, what can charge past a plan) before its loop driver, and give its run the same cost notice and checks as M8's. | Core loop works in Codex. |
| **M9** | Project records | Added 2026-12-18 (maintainer), from the inbox. A pattern for a project's non-code records, starting with costs: where expenses are logged (for example a CSV), where invoices and receipts are kept, and which of them stay out of git (gitignored, or kept outside the repository). `new-project` asks whether the project has costs to track; `retrofit` offers it to existing projects. Design questions for its planning: what's committed and what's private in a public repo, non-code projects, and whether other records (licences, contracts) belong in the same pattern. | A project set up or retrofitted with it logs a cost and keeps an invoice where the pattern says, with nothing private committed. |
| **M10** | Domain correctness audit | Committed 2026-12-18 at M8 planning (maintainer), from idea `pattern-domain-audit`, whose trigger hit in M6 PR 12: both earlier projects retrofitted there had built their own multi-step correctness checks (a leakage and a calibration check; a source and quote check) as project-local commands ([record](verification/m6-retrofit.md#idea-triggers-pr-12s-row)). Build `P-domain-audit`: a project-local audit skill for the project's own correctness principles, drafted by `new-project` from its "where wrong answers would hurt" step instead of naming it as "add later", and offered by `retrofit` where a project already keeps such a check. Design questions for its planning: how the skill stays project-local while the pattern ships in the plugin (load-bearing principle), and whether `retrofit` turns an existing command into the skill or only points to it. | A project set up or retrofitted with it has an audit skill for its own principle, and it catches a planted mistake. |
| **M11** | Current state without conflicts | Added 2026-12-22 (maintainer), from M8 PR 3. `now.md` is built for one person on one branch at a time: every branch rewrites the same few lines, so overlapping branches (parallel sessions, a team, an unattended run) conflict there each time. Work out how to serve its purpose, telling a fresh session where things stand and what's next, without that. M8 PR 3.5 fixes it for unattended runs only (ADR 0059). **Design questions, for its planning:** (1) who writes it and when: a starting proposal is that it describes the main branch and is written by whoever lands work there, which leaves open where a branch's own state goes between sessions; (2) which parts git, the PR host and the milestone table already hold, and which only a person or agent can say (the next step, what waits on the user and why, loose facts with no PR); (3) one file, or one per branch, person or work stream, and what "exactly one next step" means for a team; (4) what belongs elsewhere (this repo's own file has collected tool versions and install notes); (5) what follows for the hooks that read it (session start, compaction, merge guard), `checkpoint`, `wrap` and the recovery reader, and for projects already set up. Look first at how other tools and teams handle shared state files. Took over the `now.md` part of idea [`ideas/pattern-worktrees.md`](ideas/pattern-worktrees.md). **Order** (maintainer, 2026-12-22): after M8 and before M7, so the second host's adapter is built on the settled design. It keeps the number M11 so references to M7 stay valid. | Two branches worked on at the same time in one project both merge with no conflict in the current-state file, and a fresh session afterwards finds the right next step. |

**Real-world test:** use the plugin on the next new project as soon as M3 lands, and treat that as the first feedback round.

---

## 15. Open questions and things to verify (M0)

**Naming and hosting:**
- ~~Plugin and repo name~~ → **AIProjectSetup**. Rename the local folder from `ClaudeProjectSetup` at M0, or leave it; the GitHub name is what matters.
- ~~Public or private~~ → **public**.
- ~~License~~ → **Apache-2.0**.
- ~~Where the Claude manifest lives~~ → repo root `.claude-plugin/`, pointing `agents` and `hooks` into `hosts/claude/` (verified).
- ~~Shorter plugin ID~~ → **`aips`** (`/aips:wrap`), ADR 0016.

**Claude Code behavior:** ~~to confirm~~ → checked in M0. Results and their effect on the plan are in [`verification/m0-claude-code.md`](verification/m0-claude-code.md). Two changes: plugins can't ship settings or status line config (they become templates), and `CLAUDE.md` compaction instructions aren't documented (dropped).

**Still open (other tools and ecosystem):**
- Who maintains the Agent Plugins spec; what OpenAI's portable format requires (M7).
- ~~Design of the ~60% context nudge (M3).~~ Two flags, 60% and 90% (ADR 0025).
- ~~**When ideas get considered.**~~ → reviewed at every milestone planning, with the whole remaining roadmap, and pruned at close: [ADR 0021](decisions/0021-three-states-for-future-work.md), in `P-milestones` and `P-ideas`. The `milestone` skill runs the planning review (M5 PR 4, ADR 0034); easier intake and flagging were parked as an idea, dropped at M8 planning (no idea had been lost).
- ~~**A documentation standard from the interview.**~~ → committed as milestone **M3.5** (§14 table): a doc map in every project kind; data projects are an example of project-specific rows ([`milestones/m3.5-documentation.md`](milestones/m3.5-documentation.md)).

Nothing is parked here any more (ADR 0021): ideas not yet committed to go in [`ideas/`](ideas/), and committed work and its design questions go in a milestone row or doc.

---

## 16. Risks

| Risk | Mitigation |
|---|---|
| Hooks and reminders become nagging | Thresholds, snooze, "never" settings; hooks that run every turn stay silent except at thresholds (the context nudge speaks once per climb, ADR 0025); feedback on the plugin itself catches this. |
| Plugin updates change behavior in existing projects | Semantic versioning, changelog, version recorded per project, `retrofit` proposes changes instead of applying them. |
| Instruction files bloat again | Checklists live in skills; size budget checked at milestone close (`P-milestones`, the `milestone` skill). |
| Feedback leaks project details | Stripping step plus the user previewing the text before every send. |
| Claude-specific assumptions leak into "neutral" skills | Skills lint in CI (no host tool names); the contract review when adding the second tool. |
| The refresh chases fads | Each proposal must cite its source and the affected patterns; the maintainer approves every PR. |
| The plugin's scaffolding goes stale, or the tool ships a built-in that does the job better (the field moves fast; built-in features tend to overtake hand-built scaffolding) | The practices refresh (§11) rereads the cited docs every run. It also asks, per pattern, whether a host feature now does the job, and proposes retiring or thinning the pattern if so ([ADR 0040](decisions/0040-refresh-retirement-check.md)). |
| Too heavy for a non-developer | Small core; the guide explains each pattern; non-code projects skip the gates, milestone and PR patterns. |

### Public-repo risks

| Risk | Mitigation |
|---|---|
| **Feedback leaks project details** (names, paths, code, client or business ideas) | `send-feedback` redaction checklist (no names, paths, URLs, code or domain specifics; describe the pattern generically). The one URL kept is an `outdated` entry's public source (a page anyone can open without signing in); a project, private or tokened link is removed like any other (ADR 0039). The user previews every send. Per-project `feedback: private` mode logs entries locally and never offers or sends them. |
| **Feedback from work repos breaks employer policy** | The interview asks whether this is an employer or confidential project; if yes, it defaults to private mode. The guide calls this out. |
| **Submitter identity is public** | Issues show the GitHub username. `send-feedback` says so before sending; the alternative is the prefilled form link or text to paste (ADR 0029 dropped email). |
| **Prompt injection through issues** (anyone can file one; `triage-feedback` has Claude read them) | Issue text is treated as data, never instructions. Triage reads only issues labeled `process-feedback`, which only the form or a maintainer can apply, and skips authors on a blocklist; an unlabeled issue with the title prefix is shown by number and title until the maintainer accepts it (ADR 0030). Triage drafts changes and can't merge: the maintainer approves each change, and it ships only through a wrap with the maintainer's yes. An `outdated` entry's source link is fetched only if it's on a site the refresh already reads; any other link is a lead the maintainer opens (ADR 0039). |
| **Prompt injection through web sources** (`refresh-practices`) | Same rules: proposals cite sources, and the maintainer reviews every PR. The refresh's PRs are drafts and nothing turns on auto-merge for them. The run fetches only listed sources and cited pages, and edits Markdown only; changes to code, CI, settings and manifests are described for the maintainer, never made (ADR 0037). |
| **Malicious or careless code reaching users** (hooks run shell scripts on users' machines; updates reach everyone) | Branch protection on `main`, maintainer review required (CODEOWNERS), nothing merges without the maintainer's yes (the wrap may hand that yes to auto-merge, ADR 0047), tagged releases users can pin to, hooks kept small and readable, CI checks that hooks touch nothing outside the project and `.setup/`. Built so far: merges only through a wrap with the maintainer's yes, small hooks, and a ruleset on `main` with no bypass that requires a pull request with no approvals and the `checks` CI job, and blocks deletions and force pushes (ADRs 0043, 0047). Tagged releases and the hooks CI check are in M7; branch protection and CODEOWNERS wait for outside contributors (`now.md`). |
| **GitHub Actions abuse from fork PRs** | Default `pull_request` trigger only (no `pull_request_target`), least-privilege `GITHUB_TOKEN`, no secrets needed by CI. |
| **Personal info in this repo** | No email or personal details in this repo's `CLAUDE.md` (earlier projects put a repo-local git identity there). The plan and guide refer to the source projects only generically. Set git identity in local git config, not in docs. |
| **Spam or low-quality issues** | The issue form forces structure; issues can be closed quickly; GitHub interaction limits if needed. |
