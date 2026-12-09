#!/bin/sh
# Link check for every Markdown file in the repo (ADR 0033, point 4).
# Usage, from the repo root: sh scripts/check-links.sh [lychee args...]
#
# Checks links inside the repo, anchors included, with no network:
# lychee --offline skips outside links. Guide pages link to unpublished files
# (catalog/, skills/, ADRs) by absolute github.com URLs; --remap points those
# back at the local checkout so they're checked too. lychee skips gitignored
# files (notes.txt, .setup/local/, worktrees).
#
# lychee is a maintainer tool, not a user requirement. Without it this prints
# SKIPPED and exits 0, so a wrap isn't blocked; CI runs it and is the check
# that counts; there (CI=true) a missing lychee is an error, not a skip.
# Extra arguments go to lychee.
if ! command -v lychee >/dev/null 2>&1; then
  if [ "$CI" = true ]; then
    echo "check-links: lychee not found on PATH in CI" >&2
    exit 1
  fi
  echo "check-links: SKIPPED (lychee not installed; CI runs it)"
  exit 0
fi

# lychee needs the root as a file:// URL. On Windows (Git Bash) use the
# drive-letter form.
root=$(pwd -W 2>/dev/null || pwd)
case $root in /*) ;; *) root="/$root" ;; esac
# The pattern captures the rest of the path and the target puts it back ($1):
# lychee 0.24 left a remap without that unapplied, and --offline then
# excluded those links, so they went unchecked (found in M5 PR 9).
repo='https://github\.com/JonCrenshaw/AIProjectSetup/(?:blob|tree)/main/(.*)'

# Templates link to {{placeholders}} that new-project fills in; skip those.
exec lychee --offline --include-fragments --no-progress \
  --remap "^$repo file://$root/\$1" \
  --exclude '%7B%7B' \
  "$@" './**/*.md'
