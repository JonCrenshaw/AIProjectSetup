# skills/

Tool-neutral process skills: one folder per skill, each with a `SKILL.md`. Shipped in the plugin.

Rules:
- Refer to **capabilities** defined in [`hosts/CONTRACT.md`](../hosts/CONTRACT.md) ("run a fresh-context reviewer", "the project instructions file"), never to one tool's tool names.
- Each skill links the pattern file(s) it implements in `catalog/patterns/` (that's where formats and templates live; the guide pages explain the why).

`start` also has three supporting files for unattended runs, each read only in that kind of session: `run-setup.md`, `run-loop.md`, `run-review.md` (ADR 0058).

Built: `start`, `checkpoint`, `wrap`, `adr`, `lesson` (M1); `new-project` (M2); `send-feedback` (M4); `milestone` (M5); `retrofit` (M6). Design: [`docs/plan.md`](../docs/plan.md) §6.

Skills read project facts from `.setup/config.yml` when it exists and fall back to the defaults each skill lists (all keys and defaults: [`catalog/config.md`](../catalog/config.md)) (load-bearing principle: the process lives here, the facts live in the project).
