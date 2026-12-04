#!/bin/sh
# Version check (plan §13, ADR 0030): the plugin version must match across every
# manifest that carries one and the first version heading in CHANGELOG.md.
# Run from the repo root, or pass the root: sh scripts/check-version.sh [root]
# A wrap gate until the repo has CI; CI then runs the same command.
root=${1:-.}
main="$root/.claude-plugin/plugin.json"
fail=0

# json_versions file: every "version": "<value>" in the file, one per line (one per line of
# JSON, so keep manifests pretty-printed). A marketplace-level version must match too.
json_versions() {
  tr -d '\r' < "$1" | sed -nE 's/.*"version"[[:space:]]*:[[:space:]]*"([^"]*)".*/\1/p'
}

[ -f "$main" ] || { echo "check-version: no $main"; exit 1; }
want=$(json_versions "$main" | sed -n '1p')
[ -n "$want" ] || { echo "check-version: no version in $main"; exit 1; }

# Other manifests: checked only if they exist (the OpenAI ones come later, plan §13).
for f in "$root/.claude-plugin/marketplace.json" "$root/plugin.json" "$root/.agents/plugins/marketplace.json"; do
  [ -f "$f" ] || continue
  for v in $(json_versions "$f"); do
    [ "$v" = "$want" ] || { echo "check-version: $f has $v, plugin.json has $want"; fail=1; }
  done
done

log="$root/CHANGELOG.md"
if [ -f "$log" ]; then
  got=$(tr -d '\r' < "$log" | sed -nE 's/^## \[?v?([0-9]+\.[0-9]+\.[0-9]+[^] ]*)\]?.*/\1/p' | sed -n '1p')
  if [ -z "$got" ]; then echo "check-version: no version heading in $log"; fail=1
  elif [ "$got" != "$want" ]; then echo "check-version: $log starts at $got, plugin.json has $want"; fail=1
  fi
else
  echo "check-version: no $log"; fail=1
fi

[ "$fail" -eq 0 ] && echo "check-version: $want everywhere"
exit "$fail"
