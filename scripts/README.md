# scripts/

Repo tooling. Tests for the scripts live in `tests/scripts/run.sh`; the `check-links.sh` cases run only where lychee is installed (CI has it).

- `check-version.sh`: the plugin version must match across the manifests and the first version heading in `CHANGELOG.md` (plan §13, ADR 0030). A wrap gate in `.setup/config.yml`; CI runs the same command.
- `check-links.sh`: lychee over every Markdown file, links inside the repo and their anchors, no network (ADR 0033). Run by CI; locally it prints SKIPPED if lychee isn't installed, so it isn't a wrap gate.
- `cited-pages.sh`: every upstream doc page the repo cites, each with the files that cite it, plus bare links (no claim beside them) and pages named without an address (ADR 0037). The practices refresh reads every page it lists. A report, not a gate: it always exits 0. Add a docs host to its list when the repo starts citing a new tool.

Planned, as needed: packaging, the skills lint (no host tool names in `skills/` or `catalog/`, M7).
