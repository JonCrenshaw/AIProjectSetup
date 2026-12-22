---
name: adr
description: Record a decision as a numbered, append-only decision record (ADR), or a short stub to finish later. Use as soon as a non-trivial decision is made during work, when superseding an earlier decision, or when the user asks to record one.
---

# Decision record

Implements [`P-adr`](../../catalog/patterns/P-adr.md), as part of [`P-capture`](../../catalog/patterns/P-capture.md).

## Project facts to read

- Folder: `paths.decisions` in `.setup/config.yml`, default `docs/decisions/` (key reference: [`catalog/config.md`](../../catalog/config.md)).
- Format: if the folder has a README (or the project's instructions file) describing a format, use it. Otherwise use the format in `P-adr`.

## Steps

1. **Is it a decision worth recording?** Yes if it changes behavior users rely on, adds a dependency or service, touches the load-bearing principle, or would need explaining twice. A choice anyone would make without thinking isn't one.

2. **Who decided?** If the user agreed to it, status `Accepted`. If you're proposing it, status `Proposed` and ask the user. In an unattended run nobody can answer: a call the maintainer owns stays `Proposed` with a question parked, or is `Accepted` with a line naming the delegation it was taken under ([`run-loop.md`](../start/run-loop.md), "Calls the maintainer owns"). A `Proposed` record the user turns down becomes `Rejected`, with a line saying why.

3. **Number and name.** Next number after the highest existing `NNNN-*.md` (start at `0001`). Look on the main branch and on every unmerged branch too, local and remote (list the folder on each branch; no need to switch), so two branches don't take the same number. If two clash anyway, renumber the one that isn't merged yet, and the links to it. Slug: a few lowercase words, hyphenated.

4. **Write it.** Short: the reasoning is the valuable part.
   - **Context:** the problem or question, and the options considered.
   - **Decision:** what was chosen.
   - **Consequences:** what this makes easier, harder or required.
   A **stub** mid-work (context + decision, consequences "to fill in at wrap") is fine; the wrap's consistency pass finishes it.

5. **Superseding.** Never rewrite an accepted record. Write a new one that says what it supersedes and why, then change only the old record's status line to `Superseded by NNNN` (or `Partly superseded by NNNN` with a few words on which part). This includes a change that only adds to a list the old record states as a rule.

6. **Review (optional).** For a significant decision, if the host offers a fresh-context subagent, ask one to read the record cold and list missing alternatives or consequences.

7. **Report** the file path in one line. If the decision changes what's next, update `now.md`.
