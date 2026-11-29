# skills/

Tool-neutral process skills: one folder per skill, each with a `SKILL.md`. Shipped in the plugin.

Rules:
- Refer to **capabilities** defined in [`hosts/CONTRACT.md`](../hosts/CONTRACT.md) ("run a fresh-context reviewer", "the project instructions file"), never to one tool's tool names.
- Each skill links to the guide page for the pattern(s) it implements.

Built (M1): `start`, `checkpoint`, `wrap`, `adr`, `lesson`. Planned (see [`docs/plan.md`](../docs/plan.md) §6): `new-project` (M2), `send-feedback` (M4), `retrofit` (M6).

Skills read project facts from `.setup/config.yml` when it exists and fall back to the defaults each skill lists (load-bearing principle: the process lives here, the facts live in the project).
