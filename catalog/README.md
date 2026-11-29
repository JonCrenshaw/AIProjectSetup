# catalog/

The pattern library.

- `patterns/`: one file per pattern, each with a stable ID (e.g. `P-now`), tier (`core` / `recommended` / `optional`), what / why / when you don't need it, a tool-neutral implementation, host implementations, and signals for when to add it.
- `templates/`: files the `new-project` interview builds from (`now.md`, ADR format, instruction-file sections, `.setup/config.yml`).

The initial catalog is listed in [`docs/plan.md`](../docs/plan.md) §5. Written from M1.
