# Doc map

For each kind of explanation this project needs: the one place it lives, and which changes mean it needs checking. The wrap checks every change against this table and reports a home that should have changed but didn't. Pattern: `P-docs`.

- Writing an explanation? Put it in its home here. If no row fits, add one.
- One home per kind, so docs don't contradict each other. Link, don't copy.
- Optional columns: **Checked by** (a command or test that enforces the row) and **Owner** (who keeps it true, for shared projects).
- Once the table grows past about ten rows, group rows under headings (by area or by how often they're checked), keeping the same columns.

| Kind | Home | Check when |
|---|---|---|
| Working agreements: how sessions run, conventions, the load-bearing principle | `AGENTS.md` | A process, convention or principle changes |
| Current state: in flight, blocked, the one next step | `{{paths.now}}` | Every checkpoint and wrap |
| Why things are the way they are | `{{paths.decisions}}` (one record per decision) | A non-trivial decision is made or reversed |
| What the project is, how to run or use it | `README.md` | What it is, or how to run or use it, changes |
| Requirements: what users need installed or set up | `README.md` → **Requirements** | A program, account, OS-specific need or minimum version is added or dropped. Same change |
{{doc_map_rows}}
