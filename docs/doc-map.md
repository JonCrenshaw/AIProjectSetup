# Doc map

For each kind of explanation this project needs: the one place it lives, and which changes mean it needs checking. The wrap checks every change against this table and reports a home that should have changed but didn't. Pattern: [`P-docs`](patterns/P-docs.md).

- Writing an explanation? Put it in its home here. If no row fits, add one.
- One home per kind, so docs don't contradict each other. Link, don't copy.
- **Checked by** names a command or test that enforces the row. It's information only; gates still run from `.setup/config.yml`.

## Running the project

| Kind | Home | Check when | Checked by |
|---|---|---|---|
| Working agreements: how sessions run, conventions, the load-bearing principles | `AGENTS.md` (tool-neutral); `CLAUDE.md` imports it and adds Claude-only notes | A process, convention or principle changes. Keep `AGENTS.md` under ~150 lines | |
| Current state: in flight, blocked, the one next step | [`docs/now.md`](now.md) | Every checkpoint and wrap | Merge guard hook: blocks `gh pr merge` until `now.md` changed on the branch |
| Why things are the way they are | [`docs/decisions/`](decisions/), one ADR per decision; format in its README | A non-trivial decision is made or reversed. Always for: a pattern tier change, a new host, a new hook, a packaging or distribution change, a change in behavior for existing user projects | |
| Design and roadmap: goals, layout, catalog, milestones | [`docs/plan.md`](plan.md) (§3 is the planned layout; §14 the milestone list) | Scope, a milestone row, the planned layout or a design choice changes. An ADR that changes the design updates the plan to match | |
| A milestone's goal, scope and PR table | [`docs/milestones/`](milestones/), one file per milestone | A PR in its table finishes or changes scope | |
| Ideas worth keeping but not committed to | [`docs/ideas/`](ideas/), one file per idea | An idea is committed to a milestone (delete its file; links to it become plain text) or dropped. Part of one committed: trim the file to what's left and say where the rest went | |
| What users need installed or set up | `README.md` → **Requirements** | A program, account, OS-specific need or minimum version is added or dropped. Same PR | |
| What the project is, how to install it, how it works day to day, the skill list | `README.md` | Install steps, a skill's name or purpose, the session flow, or the milestone in the status line change | |
| What changed for users, by release | [`CHANGELOG.md`](../CHANGELOG.md) | A release: `version` changes in `.claude-plugin/plugin.json` | `sh scripts/check-version.sh` |
| How a release is made, and how feedback issues become changes | [`maintainer/release/`](../maintainer/release/SKILL.md), [`maintainer/triage-feedback/`](../maintainer/triage-feedback/SKILL.md) (ADR 0030) | A manifest that carries a version is added (also add it to `scripts/check-version.sh` and `tests/scripts/run.sh`), the issue form's label or title prefix changes, or the release steps change | |
| The guide site: what's published, theme, navigation | [`docs/_config.yml`](_config.yml) (ADR 0033); the landing page is [`docs/index.md`](index.md). Published at https://joncrenshaw.github.io/AIProjectSetup/ from `main`, `/docs` | A file or folder is added to `docs/`: it is published unless listed under `exclude:`, so add internal docs there. A guide page is added: give it `title`, `nav_order` and `parent` front matter (a page without it still shows, at the top level, titled from its first heading). A published page must not contain `{{` or `{%` outside a `{% raw %}` block: Pages runs Liquid on every page and the build fails, after the merge. The theme pin changes | |
| The first-time user's path: install, setup interview, first session, the files, feedback | [`docs/tutorial.md`](tutorial.md), a guide page. Requirements and the other install routes stay in `README.md` and are linked; the tutorial carries only the two CLI install commands | The README's install commands, `new-project`'s interview steps or file list, the `start` or `wrap` steps, or the feedback modes or threshold defaults change | |
| How the plugin fits with other plugins (EGM) | [`docs/egm.md`](egm.md), a guide page; plan §12 holds the design and links it | EGM changes what it does or where it writes, or `P-design-review` is built | |
| CI: what runs on every PR and push to `main` | [`.github/workflows/ci.yml`](../.github/workflows/ci.yml), its header comment (ADR 0033, plan §16). Runs the gates in `.setup/config.yml` plus the link check. The link check needs [lychee](https://github.com/lycheeverse/lychee) locally (a maintainer tool, not a user requirement; without it `sh scripts/check-links.sh` prints SKIPPED) | A gate is added to or dropped from `.setup/config.yml` (same PR), or an action's pinned SHA is bumped | `sh scripts/check-links.sh` |

## The plugin

| Kind | Home | Check when | Checked by |
|---|---|---|---|
| What a pattern does, for the skills and the interview | `catalog/patterns/<ID>.md`; format in [`catalog/patterns/README.md`](../catalog/patterns/README.md) | A pattern's behavior changes, or a skill that implements it changes what it does | |
| Why a pattern exists and when you don't need it | `docs/patterns/<ID>.md`, listed in [`docs/patterns/README.md`](patterns/README.md), which also holds the page format. A published page: links to anything outside the site (`catalog/`, `skills/`, ADRs) are absolute `https://github.com/JonCrenshaw/AIProjectSetup/blob/main/…` URLs (ADR 0033) | A pattern is added, removed or changes tier, or its why or when changes. Also update the tables in plan §5 and [`catalog/README.md`](../catalog/README.md) if they list it | |
| Each step a skill takes | `skills/<name>/SKILL.md` | The process changes. A skill names no tool's tools: capabilities only | |
| Every `.setup/config.yml` key: type, default, reader | [`catalog/config.md`](../catalog/config.md) | A skill or hook reads a new key, a default changes, or a key is dropped. Update [`catalog/templates/config.yml`](../catalog/templates/config.yml) to match | |
| Templates and the placeholder syntax | [`catalog/templates/README.md`](../catalog/templates/README.md); host-specific templates (`hosts/<tool>/templates/`) are listed in that host's README | A template or placeholder is added, renamed or removed | |
| The capabilities every host adapter must provide | [`hosts/CONTRACT.md`](../hosts/CONTRACT.md) | A skill or pattern needs a capability not listed | |
| How Claude Code provides each capability | [`hosts/claude/notes.md`](../hosts/claude/notes.md): the Claude feature used and which file provides it | A file under `hosts/claude/` is added or removed, or changes which Claude Code feature it uses | |
| How a host adapter's behavior looks to a user: what works in each tool, what doesn't, and using the patterns without an adapter | `docs/hosts/`, guide pages: [`claude-code.md`](hosts/claude-code.md), [`codex.md`](hosts/codex.md), [`other-tools.md`](hosts/other-tools.md), listed in [`docs/hosts/README.md`](hosts/README.md). Every behavior stated links to a `docs/verification/` note, an ADR, the adapter's notes or the tool's docs. No page named `claude.md`: Claude Code loaded it as a nested `CLAUDE.md` on Windows ([check](verification/m5-claude-md-case.md)) | A row in a host's `notes.md` changes status, a verification note finds new behavior, an adapter is added (add its page and a row in the README's table), or a skill or hook is added or dropped | `sh scripts/check-links.sh` |
| How a hook works: what it reads, prints and writes, and its limits | The header comment of its script in `hosts/claude/hooks/` | The script changes | `sh tests/hooks/run.sh` |
| Claude Code behavior we rely on, with sources and the date checked | [`docs/verification/`](verification/), one file per check | We rely on a Claude Code behavior not yet checked, or a doc page we cite changes. Never from memory | |
| What a folder holds now | A `README.md` in that folder (`catalog/`, `hosts/claude/`, `hosts/codex/`, `maintainer/`, `scripts/`…) | The folder gains or loses a kind of file | |
| The issue form process feedback arrives through: its fields and why | [`.github/ISSUE_TEMPLATE/process-feedback.yml`](../.github/ISSUE_TEMPLATE/process-feedback.yml), its header comment | A field's label, id or order, the title prefix or the label changes. `send-feedback` builds bodies and prefilled links from them: same PR | |
| This repo's setup record and process feedback log | `.setup/config.yml` (keys in `catalog/config.md`); `.setup/feedback.md` | A gate, pattern or setting changes; the wrap logs process friction | |
