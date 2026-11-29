# catalog/

The pattern library.

- `patterns/`: one file per pattern, each with a stable ID (e.g. `P-now`). Format: [`patterns/README.md`](patterns/README.md). Each has a guide page in [`docs/patterns/`](../docs/patterns/).
- `config.md`: every `.setup/config.yml` key, its type, default and reader. Skills and patterns must match it.
- `templates/`: files the `new-project` interview builds from (`now.md`, ADR format, instruction-file sections, `.setup/config.yml`).

The initial catalog is listed in [`docs/plan.md`](../docs/plan.md) §5. Core patterns written in M1, recommended ones in M2; optional ones are added when a skill needs them.
