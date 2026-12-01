# Doc map

For each kind of explanation this project needs: the one place it lives, and which changes mean it needs checking. The wrap checks every change against this table and reports a home that should have changed but didn't. Pattern: `P-docs`.

- Writing an explanation? Put it in its home here. If no row fits, add one.
- One home per kind, so docs don't contradict each other. Link, don't copy.
- Optional columns: **Checked by** (a command or test that enforces the row) and **Owner** (who keeps it true, for shared projects).

| Kind | Home | Check when |
|---|---|---|
| Working agreements: how sessions run, conventions, the load-bearing principle | `AGENTS.md` | A process, convention or principle changes |
| Current state: in flight, blocked, the one next step | `{{paths.now}}` | Every checkpoint and wrap |
| Why things are the way they are | `{{paths.decisions}}` (one record per decision) | A non-trivial decision is made or reversed |
| What the project is, what you need installed, how to run or use it | `README.md` | Setup, requirements, or how to run or use it change |
{{doc_map_rows}}
