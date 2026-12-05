# 0031. Requirements get their own starter row in the doc map

- Status: Accepted
- Date: 2026-12-04

## Context
ADR 0022 made the doc map a core pattern with four starter rows. One of them covered the whole README: what the project is, what you need installed, and how to run or use it. Process feedback issue #44 (the first sent through `send-feedback`) reported that adopting the map on an existing project, this row was too broad. What users need installed changes on its own trigger (a requirement added or dropped) and has to change in the same change, every time, while the rest of the README drifts more slowly. The project had to split the row by hand. The same entry said a single table stops reading well past about ten rows. This repo's own map had already split the row the same way.

## Decision
- The doc map template has **five starter rows**. The README row narrows to what the project is and how to run or use it. A new row, **requirements: what users need installed or set up**, lives in `README.md` → **Requirements** and is checked whenever a program, account, OS-specific need or minimum version is added or dropped, in the same change.
- The template and `P-docs` say that past about ten rows, the rows may be grouped under headings with the same columns.
- `new-project` writes the five rows. The Owner default for the requirements row is the maintainer, like the README's.

## Consequences
- New projects get a check that catches a missing requirement at the wrap of the change that added it.
- Projects set up earlier keep their combined row. The changelog says how to split it by hand (copy the row, narrow each); `retrofit` can propose it once it exists.
- Partly amends ADR 0022 (the starter row list); the rest of 0022 stands.
