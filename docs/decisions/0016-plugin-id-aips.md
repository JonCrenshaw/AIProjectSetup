# 0016. Plugin ID `aips`; manifest corrections to 0015

- Status: Accepted
- Date: 2026-11-29
- Partly supersedes: 0015 (plugin and marketplace names; the `agents` path)

## Context
Claude Code namespaces plugin skills as `/<plugin>:<skill>`. With the ID `aiprojectsetup` from ADR 0015, users would type `/aiprojectsetup:wrap`. Options considered: `aiprojectsetup` (matches the repo, long), `projectsetup`, `setup` (readable but generic, likely to clash), `aips` (short).

Writing the manifest in M1 also showed two things 0015 got wrong or didn't know (checked against the plugin manifest reference and `claude plugin validate` 2.1.330, 2026-11-29):
- The manifest's `agents` field takes `.md` file paths, not a directory. `./hosts/claude/agents/` isn't accepted.
- A plugin `hooks` file must wrap the event map in a top-level `"hooks"` key. `{"hooks": {}}` validates.

## Decision
- Plugin ID and marketplace name are both **`aips`**. Skills are `/aips:start`, `/aips:wrap`, etc. Install: `claude plugin marketplace add JonCrenshaw/AIProjectSetup`, then `claude plugin install aips@aips`. The GitHub repo keeps the name AIProjectSetup; the manifest description spells the name out.
- `hooks` points to `./hosts/claude/hooks/hooks.json`, empty (`{"hooks": {}}`) until M3.
- `agents` is left out of the manifest until an agent exists; then it lists each file under `./hosts/claude/agents/`.

## Consequences
- Short to type; the name alone doesn't explain itself, so the description and README carry that.
- `claude plugin validate .` passes with warnings. `--strict` fails because this repo's own `CLAUDE.md` sits at the plugin root (it's not loaded as plugin context, which is what we want). CI uses non-strict validation and treats other warnings as worth reading; revisit if this repo's `CLAUDE.md` ever moves.
- Version starts at `0.1.0`.
