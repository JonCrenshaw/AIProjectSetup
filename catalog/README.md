# catalog/

The pattern library.

- `patterns/`: one file per pattern, each with a stable ID (e.g. `P-now`). Format: [`patterns/README.md`](patterns/README.md). Each has a guide page in [`docs/patterns/`](../docs/patterns/).
- `config.md`: every `.setup/config.yml` key, its type, default and reader. Skills and patterns must match it.
- `templates/`: files the `new-project` interview builds from (and `retrofit` adds from), one placeholder syntax (`{{name}}`). List and rules: [`templates/README.md`](templates/README.md). Each template is linked from its pattern file.

The initial catalog is listed in [`docs/plan.md`](../docs/plan.md) §5. Core patterns written in M1, recommended ones in M2; optional ones are added when a skill needs them.
