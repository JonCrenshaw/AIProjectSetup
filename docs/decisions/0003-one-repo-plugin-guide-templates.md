# 0003. One repo holds the plugin, the guide and the templates

- Status: Partly superseded by [0033](0033-guide-site-design.md) (skills don't link to guide pages)
- Date: 2026-11-29

## Context
The plugin needs an explanation of why each pattern exists, for new users and as a tutorial. Users of tools without plugin support need something to copy.

## Decision
One public GitHub repo contains the plugin, the guide (published from `docs/` via GitHub Pages), and the pattern library and templates.

## Consequences
- Single source of truth; skills link to their guide pages.
- The repo root is also the plugin root, so maintainer-only files must stay out of the folders hosts load (see 0015).
