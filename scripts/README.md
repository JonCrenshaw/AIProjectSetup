# scripts/

Repo tooling. Tests for these live in `tests/scripts/run.sh`.

- `check-version.sh`: the plugin version must match across the manifests and the first version heading in `CHANGELOG.md` (plan §13, ADR 0030). A wrap gate in `.setup/config.yml` until the repo has CI; CI then runs the same command.

Planned, as needed: packaging, the skills lint (no host tool names in `skills/` or `catalog/`, M7).
