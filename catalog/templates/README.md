# catalog/templates/

Files the `new-project` interview builds a project from, and `retrofit` adds to an existing one. Each template belongs to a pattern, and that pattern's file links it (except `config.yml`, the setup record, which [`config.md`](../config.md) links, and `gitattributes`, which belongs to no pattern). Templates are tool-neutral: a host-specific file (a shim instructions file, a settings file) lives in the host adapter, not here.

## Placeholder syntax

One syntax: `{{name}}`, double braces around a lowercase name.

| Form | Filled with | Example |
|---|---|---|
| `{{snake_case}}` | An interview answer, or a value the skill works out. | `{{project_name}}` |
| `{{dotted.key}}` | The value of that `.setup/config.yml` key in this project, or its default from [`config.md`](../config.md) if unset. | `{{paths.now}}` |
| `{{date}}` | Today's date, `YYYY-MM-DD`. | |

Rules:

- **Fill every placeholder.** After writing a file, search it for `{{`; none may remain.
- **No answer, no line.** If a placeholder has no value, drop the whole bullet, sentence or paragraph that holds it, and a heading or lead-in line left with nothing under it. Never leave it blank or write "TBD".
- **Prose hints stay as prose.** Text in `<angle brackets>` inside a template is a hint for whoever writes the file later (the agent, at work time), not a placeholder for `new-project`. The format blocks in pattern files use the same hints.
- Templates have no conditionals or loops. A section that depends on a pattern comes from that pattern's file (its `## Implementation` snippet), inserted at `{{pattern_sections}}`.

## Templates

| Template | Pattern | Written to | When |
|---|---|---|---|
| [`AGENTS.md`](AGENTS.md) | [`P-instructions`](../patterns/P-instructions.md), with [`P-principle`](../patterns/P-principle.md) and [`P-authority`](../patterns/P-authority.md) | `AGENTS.md` (plus each host's shim from its adapter, e.g. [`hosts/claude/templates/CLAUDE.md`](../../hosts/claude/templates/CLAUDE.md)) | Setup |
| [`now.md`](now.md) | [`P-now`](../patterns/P-now.md) | `{{paths.now}}` | Setup |
| [`config.yml`](config.yml) | (setup record; [`config.md`](../config.md)) | `.setup/config.yml` | Setup. A commented example rather than placeholders: keep the keys whose values differ from the defaults or that record the setup, delete the rest. |
| [`decisions-README.md`](decisions-README.md) | [`P-adr`](../patterns/P-adr.md) | `{{paths.decisions}}README.md` | Setup. The `adr` skill reads the format from this README. |
| [`doc-map.md`](doc-map.md) | [`P-docs`](../patterns/P-docs.md) | `{{paths.doc_map}}` | Setup. The five starter rows, plus at `{{doc_map_rows}}` the rows the interview's doc-map step kept and the rows for each enabled pattern in `P-docs` "Rows by pattern" (the roadmap row only if the interview got a path). An optional column the user chose (**Owner**, **Checked by**) is added by hand to the header and every row; an empty cell gets `—`. |
| [`feedback.md`](feedback.md) | [`P-feedback`](../patterns/P-feedback.md) | `{{paths.feedback}}` | Setup, unless `feedback.mode` is `never` |
| [`gitattributes`](gitattributes) | (none: repository hygiene) | `.gitattributes` | Setup, if the project has none. Stores text files with LF line endings on every OS; Windows batch files keep CRLF. Named without the dot so it doesn't apply to this folder. |
| [`inbox.gitignore`](inbox.gitignore) | [`P-inbox`](../patterns/P-inbox.md) | appended to `.gitignore` | Setup, if `P-inbox` is enabled |
| [`milestone.md`](milestone.md) | [`P-milestones`](../patterns/P-milestones.md) | `{{paths.milestones}}m{{milestone_number}}-{{milestone_slug}}.md` | Setup for the first milestone, if `P-milestones` is enabled; later by the agent when planning one |
| [`brief.md`](brief.md) | [`P-unattended`](../patterns/P-unattended.md) | `.setup/local/runs/{{run_id}}/brief.md` | The setup session before each run |
| [`questions.md`](questions.md) | [`P-unattended`](../patterns/P-unattended.md) | `.setup/local/runs/{{run_id}}/questions.md` | The setup session before each run |
| [`run-report.md`](run-report.md) | [`P-unattended`](../patterns/P-unattended.md) | `.setup/local/runs/{{run_id}}/report.md` | The setup session before each run; loops and the driver fill it in |
| [`delegations.md`](delegations.md) | [`P-unattended`](../patterns/P-unattended.md) | `.setup/delegations.md` | The first delegation, in a review session |
| [`vision.md`](vision.md) | [`P-vision`](../patterns/P-vision.md) | `{{paths.vision}}` | Setup, if `P-vision` is enabled; `retrofit`'s adopt path where the project has no doc that does its job |
| [`idea.md`](idea.md) | [`P-ideas`](../patterns/P-ideas.md) | `{{paths.ideas}}{{idea_slug}}.md` | By the agent, when an idea is parked. Setup only creates the folder if there's an idea to put in it. |

## Placeholders used

| Placeholder | Source (interview step, plan §6) | Used in |
|---|---|---|
| `project_name` | 1.2 Basics | `AGENTS.md` |
| `project_description` | 1 The idea: a few sentences on what the project is and who it's for, drawn from the whole idea and the rounds | `AGENTS.md` |
| `distribution` | 1.4 Where it lives, public-facing projects only: end format, channels and access, chosen or still open | `AGENTS.md` |
| `load_bearing_principle`, `principle_symptom` | 6 Load-bearing principle: the rule, and what a change that breaks it looks like | `AGENTS.md` |
| `vision_summary`, `vision_audience`, `vision_core_loop`, `vision_modes`, `vision_gap`, `vision_tensions`, `vision_v1`, `vision_later`, `vision_out_of_scope`, `vision_must_never`, `vision_open_questions` | 1.3 Rounds: what the product is, who it's for and the success test, the core loop and modes, what's wrong with what exists, the tensions, v1's shape, what it must never do, and the research items | `vision.md` |
| `user_decides`, `agent_researches` | 5 Authority | `AGENTS.md` |
| `user_expert_areas`, `user_new_areas` | 3 Expertise | `AGENTS.md` |
| `correctness_principles` | 4 Where wrong answers would hurt: one bullet per principle | `AGENTS.md` |
| `conventions` | Worked out from the project kind and the user's answers: one bullet per convention (commit style, branch names, file layout) | `AGENTS.md` |
| `doc_map_rows` | 7 Doc map: one table row per suggested row the user kept (`P-docs`, "Suggested rows by shape"), plus any they added, plus the rows for each enabled pattern in `P-docs` "Rows by pattern" (step 8 decides those; step 10 gives the roadmap row its path, or leaves it out) | `doc-map.md` |
| `pattern_sections` | 8 Patterns: the instructions-file (Markdown) snippet from each enabled non-core pattern that has one, in catalog order. Core patterns' snippets are already in the template. | `AGENTS.md` |
| `next_step` | The first concrete step, agreed at the end of the interview | `now.md` |
| `milestone_number`, `milestone_title`, `milestone_slug`, `milestone_goal`, `milestone_done_when` | The first milestone, if the user has one in mind | `milestone.md` |
| `idea_slug`, `idea_title` | When an idea is parked | `idea.md` |
| `run_id` | The setup session: `YYYY-MM-DD-HHMM` when the run starts | `brief.md`, `questions.md`, `run-report.md` |
| `remote_note`, `merging`, `end_time`, `windows`, `max_loops`, `budget`, `questions_limit`, `stacking_limit`, `gate_failures`, `failed_loops`, `sign_in`, `usage_credits`, `credits_checked`, `git_identity`, `allow_rules`, `estimate`, `likely_stop` | The setup session's checks and the maintainer's answers (`P-unattended`) | `brief.md` |
| `date`, `paths.*` | Today; config | several |
