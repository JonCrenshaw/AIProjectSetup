# Tests for scripts/ (ADR 0030). Run from the repo root: sh tests/scripts/run.sh
# Each case builds a throwaway folder with manifests and a changelog, then runs
# the version check on it. Set AIPS_SH to use another shell (default sh).
root=$(pwd)
work=$(mktemp -d 2>/dev/null || echo "${TMPDIR:-/tmp}/aips-scripts.$$")
pass=0 fail=0

case_dir() { # version-in-plugin.json changelog-heading-version
  dir="$work/case$((pass + fail))"
  mkdir -p "$dir/.claude-plugin"
  printf '{\n  "name": "aips",\n  "version": "%s",\n  "license": "Apache-2.0"\n}\n' "$1" > "$dir/.claude-plugin/plugin.json"
  printf '{\n  "name": "aips",\n  "plugins": [{ "name": "aips", "source": "./" }]\n}\n' > "$dir/.claude-plugin/marketplace.json"
  printf '# Changelog\n\nIntro mentioning 9.9.9.\n\n## %s (2026-12-04)\n\n- x\n\n## 0.1.0 (2026-11-29)\n\n- y\n' "$2" > "$dir/CHANGELOG.md"
}
run() { out=$(${AIPS_SH:-sh} "$root/scripts/check-version.sh" "$dir" 2>&1); code=$?; }
check() { # name condition...
  name=$1; shift
  if "$@"; then pass=$((pass + 1)); else fail=$((fail + 1)); echo "FAIL: $name"; echo "  exit $code; output:"; printf '%s\n' "$out" | sed 's/^/    /'; fi
}
has() { printf '%s' "$out" | grep -q -- "$1"; }
ok() { [ "$code" -eq 0 ]; }
bad() { [ "$code" -ne 0 ]; }

case_dir 0.5.0 0.5.0; run
check "matching versions pass" ok
check "matching versions say so" has "0.5.0 everywhere"

case_dir 0.5.0 0.4.2; run
check "changelog behind the manifest fails" bad
check "changelog mismatch is named" has "starts at 0.4.2"

case_dir 0.5.0 0.5.0
sed 's/"source": "\.\/"/"source": ".\/", "version": "0.4.2"/' "$dir/.claude-plugin/marketplace.json" > "$dir/m" && mv "$dir/m" "$dir/.claude-plugin/marketplace.json"; run
check "mismatched marketplace version fails" bad
check "marketplace mismatch is named" has "marketplace.json has 0.4.2"

case_dir 0.5.0 0.5.0
printf '{ "name": "aips", "version": "0.4.9" }\n' > "$dir/plugin.json"; run
check "mismatched OpenAI root manifest fails" bad

case_dir 0.5.0 0.5.0
printf '{ "name": "aips", "version": "0.5.0" }\n' > "$dir/plugin.json"; run
check "matching OpenAI root manifest passes" ok

case_dir 0.5.0 0.5.0
printf '# Changelog\n\nNothing released yet.\n' > "$dir/CHANGELOG.md"; run
check "changelog without a version heading fails" bad

case_dir 0.5.0 0.5.0
rm "$dir/CHANGELOG.md"; run
check "missing changelog fails" bad

case_dir 0.5.0 0.5.0
printf '{ "name": "aips" }\n' > "$dir/.claude-plugin/plugin.json"; run
check "plugin.json without a version fails" bad

case_dir 0.5.0 0.5.0
cr=$(printf '\r')  # not sed's \r, which BSD sed doesn't know
for f in "$dir/.claude-plugin/plugin.json" "$dir/CHANGELOG.md"; do sed "s/\$/$cr/" "$f" > "$f.crlf" && mv "$f.crlf" "$f"; done; run
check "CRLF files still pass" eval 'ok && grep -q "$cr" "$dir/CHANGELOG.md"'

# Link check: an absolute github.com link to this repo is checked against the
# local files (the remap), not skipped. Needs lychee; CI has it.
if command -v lychee >/dev/null 2>&1; then
  dir="$work/links"; mkdir -p "$dir"
  printf '[b](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/b.md)\n' > "$dir/a.md"
  out=$(cd "$dir" && ${AIPS_SH:-sh} "$root/scripts/check-links.sh" 2>&1); code=$?
  check "link check: absolute link to a missing file fails" bad
  printf '# B\n' > "$dir/b.md"
  out=$(cd "$dir" && ${AIPS_SH:-sh} "$root/scripts/check-links.sh" 2>&1); code=$?
  check "link check: absolute link to a file that exists passes" eval 'ok && ! has Excluded'
else
  echo "scripts tests: link check cases skipped (lychee not installed)"
fi

# Line endings: a CRLF script fails under dash (same check as tests/hooks/run.sh).
out=$(grep -l "$(printf '\r')" "$root"/scripts/*.sh "$root"/tests/scripts/*.sh 2>/dev/null); code=0
check "line endings: scripts and their tests are LF" eval '[ -z "$out" ]'

rm -rf "$work"
echo "scripts tests: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
