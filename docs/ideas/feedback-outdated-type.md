# A feedback type for "this pattern contradicts current practice"

*Parked: 2026-12-09 (practices review; maintainer asked for it at M6 planning). Not committed to.*

**Idea:** Add an `outdated` entry type to `P-feedback`, with a required source link. `triage-feedback` routes these to the same source check `refresh-practices` does (the link is an untrusted lead the maintainer verifies), instead of counting them across projects.

**Why it might matter:** A user who finds that a pattern contradicts current guidance has no way to say so. The entry types are `friction | missing | unused | bug`, there's no field for a source, and triage weighs evidence by how many projects report the same thing, so one well-sourced report can wait forever.

**Worth doing when:** M6 builds `refresh-practices`, since the routing shares its source check. It changes user projects (log format, issue form, triage rules), so it needs an ADR.
