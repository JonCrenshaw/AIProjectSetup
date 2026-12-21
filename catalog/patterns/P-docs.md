---
id: P-docs
title: Documentation standard (doc map)
tier: core
summary: A doc map says, for each kind of explanation the project needs, where it lives and when to check it; the wrap checks every change against it.
skills: [wrap, new-project, milestone, retrofit]
capabilities: [Fresh-context subagent]
requires: [P-wrap, P-instructions]
config: [paths.doc_map]
guide: docs/patterns/P-docs.md
---

## What
Every project, code or not, keeps a **doc map**: a short table listing each kind of explanation the project needs (why something is the way it is, how a feature works, what a table or column means…), the one place it lives, and which changes mean it needs checking. The wrap's consistency pass checks each change against the map, and a whole-map pass runs when a milestone closes.

## Why
Without a plan, explanations end up wherever the session happened to put them, and "are the docs still right?" has no list to check against. Docs stay current when they change with the change and when someone is responsible for them. Review dates help less (ADR 0022). The map gives the wrap a concrete list and gives each kind of explanation exactly one home, so docs don't contradict each other.

## When you don't need it
Never skip it. Minimal version: the five starter rows (instructions file, `now.md`, decision records, README, requirements).

## Implementation
- The map is its own file at `paths.doc_map` (default `docs/doc-map.md`). The instructions file links to it in one line and never copies it. Template: [`templates/doc-map.md`](../templates/doc-map.md).
- **Columns:** **Kind** (what needs explaining) · **Home** (a path, a folder, or a rule like "a README in each module folder") · **Check when** (the files or events whose change means "check this", in plain words or globs). Optional: **Checked by** (a command or test that enforces the row; it's information only, and commands still run as gates) and **Owner** (suggested when `project.team` isn't `solo`).
- The rows belong to the project. Add a row when a new kind of explanation turns up; remove one when its home is gone.
- **Requirements get their own row.** What users need installed or set up changes on its own trigger (a requirement added or dropped) and must change in the same change, so it doesn't share the README's broader row.
- **Grouping:** past about ten rows, group rows under headings with the same columns.
- **At every wrap:** for each changed file, find the rows whose "check when" applies, and ask whether that home was updated or is still true. Judge from the trigger, not a strict glob match: indirect drift is the case path filters miss. Also check the map: a home that no longer exists, or a new doc that no row covers.
- **Misses are reported, not blocking.** The user fixes the doc or says why it isn't needed. The reason goes in the PR body.
- **At milestone close:** one pass over the whole map. Is each home still true? Are any docs dead? Is a planned home that's still unwritten still wanted? (`P-milestones`.)
- **No review dates.** They nag, and a file's last-changed date proves nothing.
- **Writing for an agent reader:** plain Markdown with headings; one topic per file; link, don't copy; docs next to what they describe; one home per kind; write only what isn't obvious from the code or content; delete dead docs rather than keep them.
- **Planned homes:** a row may name a home that isn't written yet. That's planned, not missing: the first explanation of that kind creates it. The milestone-close pass asks whether a home still unwritten is still wanted.

### Suggested rows by shape
`new-project` offers these on top of the five starter rows, picking the ones the interview answers point to. The user keeps, rewrites or drops each. Homes are defaults; use the project's own layout.

| Shape | Kind | Home | Check when |
|---|---|---|---|
| Code | How the parts fit together | `docs/architecture.md` | A part is added or removed, or how parts talk to each other changes |
| Code | How a module or feature works | A README in each module folder | That module's behavior changes |
| Code | The public interface: commands, options, API, config keys | `docs/reference.md`, or generated from the code | The interface changes |
| Code | What changed for users, by release | `CHANGELOG.md` | A user-visible change ships |
| Non-code | Style and voice | `docs/style.md` | A tone, format or naming choice changes |
| Non-code | Structure: what goes where | `docs/outline.md` | A section is added, moved or cut |
| Non-code | Sources behind facts and quotes | `docs/sources.md` | A fact, figure or quote is added or changed |
| Non-code | How it gets published | `docs/publishing.md` | The format, channel or access changes |
| Data-heavy | The data model: entities and how they relate | `docs/data-model.md` | A table or entity is added, or a relationship changes |
| Data-heavy | What each table and column means | Next to its definition (a schema or properties file) | A table or column is added or changed |
| Data-heavy | Metric definitions, one place for each | `docs/metrics.md`, or the project's semantic layer | A metric is added or its logic changes |
| Data-heavy | Where each source comes from: origin, refresh, known quirks | `docs/data-sources.md` | A source is added, or its feed or quirks change |

Data-heavy is an add-on: a data project also gets the code or non-code rows that fit. Its rows start on day one, because describing tables and metrics later costs far more than describing them as they're made. A row's **Checked by** can name a project's own check (for example, one that fails when a column has no description); writing that check is project work.

### Rows by pattern
Some recommended patterns create a home of their own. When the pattern is on, `new-project` adds its rows next to the starter rows without asking (the user can still drop them), except the roadmap row, whose path comes from a question at setup. Paths follow `paths.*`.

| Pattern | Kind | Home | Check when |
|---|---|---|---|
| `P-milestones` | A milestone's goal, scope and PR table | `docs/milestones/`, one file per milestone | A PR in its table finishes or changes scope |
| `P-milestones` | Design and roadmap: later milestones, as rows until their doc is written | The plan or roadmap file the user names at setup (`new-project` asks); no answer, no row, and the `milestone` skill asks when it first needs one | A milestone is added, moved, dropped or closed |
| `P-ideas` | Ideas worth keeping but not committed to | `docs/ideas/`, one file per idea | An idea is committed to a milestone (delete its file; links to it become plain text) or dropped. Part of one committed: trim the file to what's left and say where the rest went |
| `P-permissions` | Host settings: permission allowlist, plugin auto-enable | Each host's settings file (the host adapter names it) | `gates` or `permissions.allow` changes: the allowlist doesn't follow by itself |
| `P-vision` | What the product is and does: core loop, modes, scope, what it must never do | `docs/vision.md` | A feature adds, removes or changes what the product does, a mode, the scope or the never-list; an open question is answered |

### Instructions-file line
```markdown
- Writing an explanation → put it where the doc map ([`docs/doc-map.md`](docs/doc-map.md)) says; if no row fits, add one.
```

This line goes under "save as you go" in the instructions file; the instructions template already has it.

## With host capabilities
- **Fresh-context subagent:** give it the diff and the map, and ask which rows the change touched without updating them.
- Fallback: the agent walks the map itself during the wrap.

## Signals to add it
Always.
