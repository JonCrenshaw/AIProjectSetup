# `.setup/config.yml` reference

Project facts the skills read. It lives in the user's project at `.setup/config.yml`, is committed, and is written by `new-project`. Decision: [ADR 0017](../docs/decisions/0017-config-schema.md). Commented example: [`templates/config.yml`](templates/config.yml).

## Rules

- **Every key is optional.** No file, or a missing key, means the default below. A project with no `.setup/config.yml` behaves exactly like one with every default.
- **Format:** YAML. A dotted name here (`paths.now`) means nesting (`paths:` → `now:`).
- **Paths** are relative to the project root. Folders end in `/`.
- **Unknown keys are ignored**, so a config written by a newer plugin still works with an older one. Don't invent keys; add them here first.
- **Wrong type or unreadable file:** say so in one line, use the defaults for what can't be read, and carry on. Never rewrite the file to fix it without the user's yes.
- **Only facts a skill reads later go here.** Prose answers (principle, authority, expertise, correctness concerns) go in the instructions file.
- **Every key a skill or pattern reads is listed here with the same default.** A skill's key table and a pattern's `config:` list must match this page.

## Keys

### Setup record

Written by `new-project`, or by `retrofit` for a project set up without it. They record how the project was set up; only `project.remote` changes what a skill does, `plugin_version` decides whether `start` offers `retrofit`, and `wrap` may add `P-gates` to `patterns`.

| Key | Type | Default | Read by |
|---|---|---|---|
| `plugin_version` | string (semver) | none: set up before config existed, or by hand | `retrofit` (picks its path: adopt without it, upgrade when older; writes the installed version); `start` (offers `retrofit` once per installed version when it's older) |
| `patterns` | list of pattern IDs | none: treat as core patterns only | `retrofit` (writes it on the adopt path); `new-project`; `wrap` (step 5 adds `P-gates`) |
| `hosts` | list of host adapter names (`hosts/<name>/`), e.g. `claude` | none: unknown | `new-project` (step 10: shim instructions file and, with `P-permissions`, host settings files from each adapter, or a status-line-only settings file with `P-context`) |
| `project.kind` | `code` · `non-code` | `code` | `new-project` (pattern choice); `retrofit` (pattern choice on the adopt path) |
| `project.team` | `solo` · `shared` | `solo` | `new-project` (pattern choice); `retrofit` (pattern choice on the adopt path) |
| `project.remote` | `local` · `private` · `public` | none: not decided | `new-project` (step 1 asks it); `wrap` (settled before step 1, carried out in step 7: offers to create a missing remote with this visibility, or stops after the commit for `local`) · `P-wrap` |

A bursty time pattern has no key of its own: `new-project` sets a lower `staleness.recap_after_days` and suggests smaller milestones.

### Paths

| Key | Type | Default | Read by |
|---|---|---|---|
| `paths.now` | path | `docs/now.md` | `start`, `checkpoint`, `wrap`, `milestone`; Claude hooks (ADR 0020); Claude recovery reader (ADR 0023) · `P-now`, `P-milestones` |
| `paths.decisions` | folder | `docs/decisions/` | `adr`, `checkpoint`, `wrap`; Claude recovery reader (ADR 0023) · `P-adr` |
| `paths.inbox` | path | `notes.txt` | `start`, `checkpoint`, `wrap`; Claude recovery reader (ADR 0023) · `P-start`, `P-inbox` |
| `paths.feedback` | path | `.setup/feedback.md` | `new-project` (writes it); `start`, `wrap`, `send-feedback`, `milestone`; Claude session-start hook · `P-feedback`, `P-milestones` (unsent planning entries; the close's feedback summary) |
| `paths.milestones` | folder | `docs/milestones/` | `start`, `wrap`, `milestone`; Claude hooks (ADR 0020) · `P-milestones`, `P-inbox` |
| `paths.ideas` | folder | `docs/ideas/` | `start`, `wrap`, `milestone` · `P-ideas`, `P-inbox`, `P-milestones` |
| `paths.vision` | path | `docs/vision.md` | `new-project` (writes it, step 10; reads it in the goldfish check, step 10.5); `retrofit` (adopt path: an existing doc can be its home) · `P-vision` (ADR 0056) |
| `paths.doc_map` | path | `docs/doc-map.md` | `new-project` (writes it, step 10); `wrap` (consistency pass); `milestone` (whole-map pass at close) · `P-docs` (ADR 0022), `P-wrap`, `P-milestones` |

### Session start

| Key | Type | Default | Read by |
|---|---|---|---|
| `staleness.recap_after_days` | integer ≥ 1 | `14` | `start` · `P-start` |

### Wrap

| Key | Type | Default | Read by |
|---|---|---|---|
| `gates` | list of shell commands, run from the project root | `[]` (none) | `wrap`; `new-project` (step 10: one allowlist rule each, with `P-permissions`) · `P-wrap`, `P-gates`, `P-permissions` |
| `wrap.merge` | boolean | `true` | `wrap` · `P-wrap` |
| `wrap.merge_method` | `squash` · `merge` · `rebase` | `squash` | `wrap` · `P-wrap` |

### Feedback

| Key | Type | Default | Read by |
|---|---|---|---|
| `feedback.mode` | `threshold` · `ask-every-wrap` · `private` · `never` | `threshold` | `new-project` (asks it; in `never`, skips the log and the retrospective); `start`, `wrap`, `send-feedback`, `milestone`; Claude session-start hook (offers only in `threshold` and `ask-every-wrap`) · `P-feedback`, `P-milestones` (the close skips its feedback summary in `never`) |
| `feedback.threshold_entries` | integer ≥ 1 | `5` | `start`, `wrap`; Claude session-start hook · `P-feedback` |
| `feedback.threshold_days` | integer ≥ 1 | `30` | `start`, `wrap`; Claude session-start hook · `P-feedback` |

The threshold is reached when unsent entries reach `threshold_entries`, or the oldest unsent entry is `threshold_days` old. Unsent entries are counted by `P-feedback`'s rule (exact `  Sent: no` lines under `## Entries`).

Modes: `threshold` offers to send at the threshold. `ask-every-wrap` does the same, and `wrap` also offers whenever there's at least one unsent entry. `private` logs entries but never offers or sends them. `never` logs nothing. Answering "never" to an offer sets `private`, with the user's yes. "Not now" is a per-machine snooze in `.setup/local/feedback.json`, not a key (`P-feedback`).

### Hooks

| Key | Type | Default | Read by |
|---|---|---|---|
| `hooks.enabled` | boolean | `true` | Claude hooks (M3, ADR 0020): `false` makes every hook exit silently |

### Context

| Key | Type | Default | Read by |
|---|---|---|---|
| `context.nudge_at` | integer 1–100, or `off` | `60` | Claude context nudge hook (ADR 0025): past this % of the way to automatic compaction, offer to checkpoint and continue fresh at the next step boundary · `P-context` |
| `context.urgent_at` | integer 1–100, or `off` | `90` | Claude context nudge hook (ADR 0025): past this %, offer to checkpoint now · `P-context` |
| `context.window` | integer (tokens) | where Claude Code compacts: `CLAUDE_CODE_AUTO_COMPACT_WINDOW` if set (at least 100000; at most 200000 on a 200K model, such as Sonnet 4.5, or when `CLAUDE_CODE_DISABLE_1M_CONTEXT` is set; 0 ignored), else by model (400000 for the models on Claude Code's 400K list, 1000000 for Mythos, else 200000, and 200000 for every model when `CLAUDE_CODE_DISABLE_1M_CONTEXT` is set; the model on the transcript line, else the one recorded at session start); `1000000` once usage passes it | Claude context nudge hook (ADR 0026, 0027, 0028, 0038, 0042): the token count that counts as 100%, used to turn the transcript's token count into a % where no status line runs (the desktop app). Leave it unset unless the default is wrong; setting the full window (`1000000`) puts the flags after compaction · `P-context` |

Each flag speaks once as usage climbs past it, and again after usage falls back (compaction) and climbs again. An unreadable value turns that flag off. On Claude the nudge reads the project's status line record, or the session transcript where no status line runs (ADR 0026).

### Permissions

Tool-neutral answers for host settings files (ADR 0024, filling the section ADR 0017 reserved). Each host adapter turns them into its own format, for example the Claude adapter's project settings file.

| Key | Type | Default | Read by |
|---|---|---|---|
| `permissions.allow` | list of commands, run from the project root; a trailing ` *` means "with any arguments" | `[]` (none) | `new-project` (step 10 writes the host allowlist: the adapter's read-only set, one rule per `gates` command, and these); `retrofit` (adopt path, where the project has no settings file; either path, a user's own rule they choose to record, ADR 0046) · `P-permissions` |
| `permissions.auto_enable` | boolean | `false` | `new-project` (step 10: host settings turn the plugin on for everyone who opens the folder); `retrofit` (adopt path, where the project has no settings file; either path, to record what an existing settings file does, ADR 0046) · `P-permissions` |
| `permissions.auto_update` | boolean | `false` | `new-project` (step 8 asks it after `auto_enable`; step 10: with `auto_enable`, the host settings turn on plugin auto-update for everyone who trusts the folder); `retrofit` (as `auto_enable`) · `P-permissions` (ADR 0046) |

Never put an outward-facing command (push, merge, release, publish, creating issues, comments or repositories, sending messages, deleting remote data) or a local commit in `permissions.allow`; `new-project` doesn't write one (commits happen only in a wrap, with a yes).

### Unattended runs

Starting values the setup session puts in a run's brief (`P-unattended`; ADRs 0053, 0054). The run and its driver read the brief, so changing a key affects the next run only.

| Key | Type | Default | Read by |
|---|---|---|---|
| `unattended.questions_limit` | integer ≥ 1 | `10` | `start` (setting up a run): the run stops when this many questions are open · `P-unattended` |
| `unattended.stacking_limit` | integer ≥ 1 | none: no limit | `start` (setting up a run): the most unmerged branches in one chain · `P-unattended` |
| `unattended.gate_failures` | integer ≥ 1 | `2` | `start` (setting up a run): the run stops when the gates have failed this many times on one item · `P-unattended` |
| `unattended.failed_loops` | integer ≥ 1 | `2` | `start` (setting up a run): the run stops after this many failed loops in a row · `P-unattended` |
| `unattended.cost_notice` | boolean | `true` | `start` (setting up a run): `false` leaves out the cost notice; the checks still run · `P-unattended` |

## Adding a key

1. Add it here: type, default, who reads it. The default must keep existing projects working unchanged.
2. Add it to the reading skill's table and the pattern's `config:` list, with the same default.
3. Renaming or removing a key, or changing a default, changes behavior in existing projects: it needs an ADR ([`docs/decisions/`](../docs/decisions/)).
