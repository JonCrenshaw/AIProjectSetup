# M5: Guide

*Status: planned · started 2026-12-05 · plan: [`plan.md`](../plan.md) §1, §5, §12, §14*

## Goal

Publish the guide (plan §1, item 2): a GitHub Pages site that explains the *why* of the plugin in plain language and doubles as the tutorial. A newcomer lands on it, installs the plugin, runs the setup interview and finishes a first session using only the guide. Every pattern has a full "why" page in place of today's 13-line placeholders, each tool has a page, and the site says early that the plugin is built mainly for GitHub (PR, issue and feedback steps use it; other hosts get a compare link or text to paste).

The guide follows the M3.5 documentation standard: each kind of page has one home in the doc map, links rather than copies, and is checked when what it explains changes. Pattern pages explain; `catalog/patterns/` stays the machine-readable source the skills read.

Two plugin changes come in before the pages that describe them: a `milestone` skill that runs the planning review and the milestone close from steps instead of from memory, and minimal CI, so the guide's links are checked and the existing gates run on every PR.

**Done when:** a newcomer can install the plugin and set up a project using only the live guide (plan §14). Seen after the guide's last page merges (PR 9), since Pages serves only `main`: a fresh-context agent that has read none of the repo follows the live site on a throwaway project, and its run is recorded in `docs/verification/m5-newcomer.md`. A real person's run is added there if one happens.

## Out of scope

- **A Codex guide beyond a stub.** M5 ships a Codex page that says what's missing and points to M7 (maintainer, 2026-12-05). The full page comes with the adapter.
- **The best-practices refresh and `retrofit`** (M6). The guide names `retrofit` as coming, not as available.
- **Building the optional patterns** (`P-design-review`, `P-domain-audit`, `P-costs`, `P-worktrees`). They stay ideas. The guide lists them as "available later" with a line each, and explains how the plugin fits with EGM (plan §12) without building `P-design-review`.
- **Easier idea intake and flagging ideas mid-milestone**: still an idea ([`ideas/idea-intake-and-flagging.md`](../ideas/idea-intake-and-flagging.md)). Only its planning-skill part comes in (PR 4).
- **The CI checks still tied to branch protection** (CODEOWNERS, hooks touch nothing outside the project and `.setup/`, plan §16): they stay with the deferred branch-protection item in `now.md`. **Skills lint** stays in M7.
- **A custom domain, search, analytics or a theme of our own.** The site starts with what Pages gives for free.

## PRs

Each PR is sized to finish, wrap included, in one session.

| # | Branch | Contents | Done when |
|---|---|---|---|
| 1 | `docs/m5-guide-plan` | This doc. Plan §5, §13, §14, §15 and §16 changed to match the planning review. Idea files committed, trimmed or updated. | Merged. |
| 2 | `docs/m5-site-design` | Research from sources, not memory (a subagent, summary kept): GitHub Pages publishing options (branch folder with Jekyll vs. an Actions build), what a Pages site publishes from a folder that also holds internal docs, navigation, Markdown link checkers that run in Actions and locally, least-privilege workflow permissions. Answer the design questions below; record them in an ADR. Also settle how the newcomer test runs (below). | Every design question answered or scheduled; ADR merged with sources cited. |
| 3 | `feat/m5-site-ci` | The site skeleton per the ADR: Pages config, landing page (what this is, "built mainly for GitHub", where to start), navigation, the guide's pages listed. CI: one workflow on the default `pull_request` trigger (and push to `main`), least-privilege token, no secrets, running the guide link check, `sh scripts/check-version.sh`, `sh tests/scripts/run.sh` and `sh tests/hooks/run.sh`. `.setup/config.yml` gates and plan §13 say CI runs the same commands. Doc map rows for the site's page kinds and for CI; README links the guide. Turn Pages on in the repo settings (maintainer). | CI passes on the PR and fails on a planted broken link (seen on the branch). The site serves the landing page: seen after the merge, recorded in this doc's log. |
| 4 | `feat/m5-milestone-skill` | Skill `skills/milestone/` with two modes. **Plan:** the planning review in `P-milestones` (whole remaining roadmap, orphan check across every list of future work, each idea committed, kept or dropped), then the doc from the template and the review in its first log line. **Close:** the doc map pass, ideas pruned, process feedback summarized, plus the checks from the `pattern-milestone-review` idea: instructions file against its size budget, skills nobody used this milestone, skill candidates (multi-step work done from memory more than once). ADR: `P-milestone-review` is folded into `P-milestones`' close and its ID retired; plan §5 and the catalog updated (§16 already points to the close). Plan mode also reads the feedback log's unsent entries for `P-milestones` and `P-ideas`, so planning applies what was logged before it's sent. `wrap` and `start` point to the skill where they name planning or close. Skills README, README skill list, catalog. | On a throwaway project with a plan, two ideas and a closed milestone, plan mode records a review that covers every row and idea, and close mode finds a planted oversized instructions file and a planted skill candidate. |
| 5 | `docs/m5-pages-session` | Full "why" pages for the patterns a session runs through: `P-instructions`, `P-principle`, `P-authority`, `P-now`, `P-start`, `P-capture`, `P-wrap`. Each: what it is, why (the problem it solves, with an example of how it plays out in a session), when you don't need it, how to start small, and a link to its catalog file. The page format goes in `docs/patterns/README.md` so later pages and new patterns match. | Every listed page has the sections in the format, none says "Stub", and the link check passes. |
| 6 | `docs/m5-pages-records` | The same for `P-adr`, `P-lessons`, `P-context` (with the context / memory / knowledge comparison from the idea), `P-feedback`, `P-docs`. | As PR 5. |
| 7 | `docs/m5-pages-recommended` | The same for `P-inbox`, `P-milestones` (describing the `milestone` skill), `P-ideas`, `P-gates`, `P-permissions`. A short "available later" section for the optional patterns, and a page or section on how the plugin fits with EGM (plan §12). | As PR 5; no pattern page says "Stub". |
| 8 | `docs/m5-tutorial` | The tutorial: install, run `new-project`, the first session (`start` → work → `wrap`), what the files it made are for, and where feedback goes. Written as one path for a first-time user, linking to the pattern pages for the why. Requirements stay in the README (one home); the tutorial links there. | A fresh-context agent given only the tutorial's text can name every step and file without guessing; its questions are fixed. |
| 9 | `docs/m5-tool-pages` | `docs/hosts/claude.md`: what works in Claude Code and in Cowork and the desktop app (hooks, status line, what the app doesn't run, from `hosts/claude/notes.md` and `docs/verification/`, not memory). `docs/hosts/codex.md`: a stub saying what's missing and that it comes in M7. An "other tools" page: using the pattern library by hand. | Every claim about a tool's behavior links to a verification note or doc page; the link check passes. |
| 10 | `test/m5-newcomer` | The newcomer test on the live site (below); fix what it shows. | Done-when seen and recorded in `docs/verification/m5-newcomer.md`. |
| 11 | `docs/m5-close` | Milestone close with the `milestone` skill (doc map pass, ideas pruned, feedback summary, the new checks). Release. Small items left over from earlier PRs go in earlier PRs or here, never in PR 10. | Close recorded in this doc's last log line; M5 marked done in `now.md`. |

Order: 2 → 3, then 4, then 5–9 in any order, then 10 → 11. The ADR from PR 2 decides where pages live, which 3 builds and 5–9 fill. 4 comes before 7 so the `P-milestones` page describes the skill as it is. 10 needs every page live. The close is its own PR because M4's last PR held the done-when run, the close and leftovers, and had to be split mid-way (feedback log, 2026-12-05).

## Design questions for PR 2

1. **What gets published.** Pages from `docs/` publishes everything in it, including the plan, ADRs, `now.md` and milestone docs. They're public in the repo anyway, but a newcomer shouldn't land on them. Publish all of `docs/` with the guide pages in front, or move the guide into its own folder (and what that does to the doc map and to links from skills and the catalog)?
2. **Build.** Pages' built-in Jekyll from a branch folder, or an Actions build? Which needs no secrets, keeps working with no maintenance, and lets plain Markdown links (`P-now.md`) work both on github.com and on the site?
3. **Navigation and order.** How a reader finds the tutorial first, then patterns by tier, then tool pages. Without a theme of our own.
4. **Link check.** Which checker, run how in CI and locally (`sh`, no install beyond what CI has), and whether it checks outside links or only links inside the repo (outside links break for reasons we don't control).
5. **Skill links to the guide.** Plan §1 says each pattern links to its page. Do skills and catalog files link to site URLs or repo paths?
6. **Newcomer test.** How a fresh-context agent reads the live site (fetching pages, not the repo), which throwaway project it sets up, and what counts as "using only the guide": it may not read the repo, but may it read the plugin's own skill text once installed?

## Design notes

- **Load-bearing principle:** the guide explains the process; it never carries steps a skill doesn't. When a page and a skill disagree, the skill is right and the page is fixed. The `milestone` skill stays generic: it reads the project's plan, ideas folder and doc map from `.setup/config.yml` paths.
- **Tool-neutral:** pattern pages describe capabilities, as the catalog does. Anything tool-specific goes on the tool pages, which link to `docs/verification/` for every behavior they state.
- **Public-repo rules:** the CI workflow uses the default `pull_request` trigger, a read-only token and no secrets (plan §16). Pages settings are changed by the maintainer.
- **"Come up twice":** the `milestone` skill: planning ran from the pattern file at M3.5, M4 and M5 planning, and the close ran from memory at M4. CI: plan §13 and §16 expect it, and a guide with dozens of internal links needs a link check.
- **ADRs:** PR 2 (site design). PR 4 (retire `P-milestone-review`, a catalog change). PR 3 if CI changes how gates run for user projects (it shouldn't: user projects keep their own gates).

## Log

- 2026-12-05: doc written. Planning review:
  - **This row:** still wanted as written. Per-tool pages: a full Claude Code page and a Codex stub that points to M7 (maintainer), plus a page on using the patterns by hand. The site design (what's published from `docs/`, the build, link checks) goes to an ADR in PR 2 before any page is written, since the plan's "published from `docs/`" would also publish the plan, ADRs and `now.md`. The done-when can only be seen after the merge, so the last PR runs it on the live site.
  - **Later rows:** M6 unchanged. M7 gains the full Codex page (its stub comes in M5); skills lint stays there.
  - **Orphan check:** looked at plan §3 (layout), §5 (pattern table), §11, §13, §15 and §16 as well as the milestone rows. Found two things without an owner. **CI:** plan §3 lists `.github/workflows/`, §13 runs the version check "in CI once there is CI", §16 relies on CI, and no milestone builds it. It comes into PR 3 (maintainer), with the guide's link check. The §16 checks tied to branch protection stay deferred with it. **The size budget:** §16 says the instructions file's size budget is "enforced by the milestone-close review", which was only an idea; PR 4 builds it into the close.
  - **Ideas:** `idea-intake-and-flagging`: the planning-skill part is committed to PR 4 (third time the review ran from the pattern file); intake and flagging stay parked, since no idea has been lost yet. `pattern-milestone-review`: committed to PR 4 and folded into `P-milestones`' close (maintainer), so its file is deleted and its ID retires in PR 4's ADR. `context-memory-knowledge-split`: committed to PR 6 (its trigger is the `P-context` page's next revision); file deleted. `pattern-design-review`: kept as a pattern; the guide explains how the plugin fits with EGM (PR 7) without building it. `data-project-doc-spec`, `pattern-costs`, `pattern-domain-audit`, `pattern-worktrees`: kept, none at its trigger.
- 2026-12-07: PR 1 wrap. Reading the feedback log showed an unsent 2026-12-05 entry on `P-milestones` (plan the close as its own PR) that the draft table broke, so the close moved out of PR 10 into a new PR 11, and PR 4's plan mode gains a step to read unsent feedback for the planning patterns (logged as a new entry). The first idea files deleted under `P-ideas` left links in the M3.5 and M4 docs and ADR 0022; they're now plain text naming where the idea went, and `P-ideas` and the doc map's ideas row say so.
