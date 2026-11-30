# Hook tests (ADR 0020). Run from the repo root: sh tests/hooks/run.sh
# Each case builds a throwaway git repo, runs a hook with a fixture on stdin and
# CLAUDE_PROJECT_DIR set, and checks the exit code, output and files written.
# Set AIPS_SH to run the hooks with another shell (default sh), e.g. AIPS_SH=dash.
root=$(pwd)
hooks="$root/hosts/claude/hooks"
fx="$root/tests/hooks/fixtures"
work=$(mktemp -d 2>/dev/null || echo "${TMPDIR:-/tmp}/aips-hooks.$$")
pass=0 fail=0
day=86400 now_s=$(date +%s)

# new_repo [setup]: fresh repo with a committed now.md (dated 3 days ago) and, if
# "setup", a .setup/ folder. Leaves you in it.
new_repo() {
  dir="$work/case$((pass + fail))"
  mkdir -p "$dir" && cd "$dir" || exit 1
  git init -q -b main . 2>/dev/null || { git init -q . && git checkout -q -b main; }
  git config user.email t@example.invalid && git config user.name test
  mkdir -p docs && echo "# Now" > docs/now.md
  [ "$1" = setup ] && mkdir -p .setup && echo "plugin_version: 0.3.0" > .setup/config.yml
  commit_at $((now_s - 3 * day)) "docs: now"
}
commit_at() { # epoch message
  git add -A && GIT_COMMITTER_DATE="@$1" GIT_AUTHOR_DATE="@$1" git commit -q -m "$2"
}
run() { # hook fixture → $out, $code
  out=$(CLAUDE_PROJECT_DIR="$dir" ${AIPS_SH:-sh} "$hooks/$1.sh" < "$fx/$2" 2>&1); code=$?
}
check() { # name condition...
  name=$1; shift
  if "$@"; then pass=$((pass + 1)); else fail=$((fail + 1)); echo "FAIL: $name"; echo "  exit $code; output:"; printf '%s\n' "$out" | sed 's/^/    /'; fi
  cd "$root" || exit 1
}
has() { printf '%s' "$out" | grep -q -- "$1"; }
hasnt() { ! has "$1"; }
ok() { [ "$code" -eq 0 ]; }
silent() { ok && [ -z "$out" ]; }
breadcrumb() { # epoch head_epoch uncommitted
  mkdir -p .setup/local
  printf '{"time":"T","epoch":%s,"session_id":"s","reason":"exit","branch":"main","head_epoch":%s,"uncommitted":%s,"transcript_path":"/t/s.jsonl"}\n' "$1" "$2" "$3" > .setup/local/breadcrumb.json
}

# --- SessionStart ---
new_repo; run session-start session-start-startup.json
check "start: quiet without .setup/" silent

new_repo setup; printf 'hooks:\n  enabled: false   # off\n' >> .setup/config.yml
run session-start session-start-startup.json
check "start: quiet with hooks.enabled false" silent

new_repo setup; run session-start session-start-startup.json
check "start: status shows branch and now.md age" eval 'ok && has "Branch: main" && has "docs/now.md: last committed 3 day" && hasnt "missed wrap"'

new_repo setup; echo x > a.txt; commit_at $((now_s - day)) "feat: a"; echo y > b.txt
run session-start session-start-startup.json
check "start: counts commits since now.md and uncommitted files" eval 'ok && has "1 commit(s) on this branch since" && has "1 uncommitted file"'

new_repo setup; mkdir -p notes && git mv docs/now.md notes/state.md && commit_at $((now_s - 2 * day)) "docs: move"
printf 'paths:\n  now: "notes/state.md"  # moved\n' >> .setup/config.yml
run session-start session-start-startup.json
check "start: reads paths.now from config" eval 'ok && has "notes/state.md: last committed 2 day"'

new_repo setup; git rm -q docs/now.md && commit_at $((now_s - day)) "chore: no now"
breadcrumb "$now_s" "$now_s" 2
run session-start session-start-startup.json
check "start: no now.md → says nothing about it or a missed wrap" eval 'ok && hasnt "now.md" && hasnt "missed wrap"'

new_repo setup; breadcrumb $((now_s - day)) $((now_s - 3 * day)) 2
run session-start session-start-startup.json
check "start: missed wrap from uncommitted work at exit" eval 'ok && has "Possible missed wrap" && has "2 uncommitted" && has "/t/s.jsonl"'

new_repo setup; echo x > a.txt; commit_at $((now_s - 2 * day)) "feat: a"; breadcrumb $((now_s - day)) $((now_s - 2 * day)) 0
run session-start session-start-startup.json
check "start: missed wrap from commits after now.md" eval 'ok && has "Possible missed wrap" && has "commits after"'

new_repo setup; breadcrumb $((now_s - day)) $((now_s - 3 * day)) 0
run session-start session-start-startup.json
check "start: clean exit after a wrap → no warning" eval 'ok && hasnt "missed wrap"'

new_repo setup; breadcrumb $((now_s - 4 * day)) $((now_s - 4 * day)) 3
run session-start session-start-startup.json
check "start: now.md committed after the breadcrumb → recovered, no warning" eval 'ok && hasnt "missed wrap"'

new_repo setup; breadcrumb $((now_s - day)) $((now_s - 3 * day)) 3; echo more >> docs/now.md
run session-start session-start-startup.json
check "start: now.md changed but uncommitted (checkpoint) → no warning" eval 'ok && has "changed and not yet committed" && hasnt "missed wrap"'

# --- SessionEnd ---
new_repo; run session-end session-end-exit.json
check "end: quiet and writes nothing without .setup/" eval 'silent && [ ! -e .setup ]'

new_repo setup; echo x > a.txt
run session-end session-end-exit.json
bc=$(cat .setup/local/breadcrumb.json 2>/dev/null)
want='"transcript_path":"C:\\Users\\u\\.claude' # still JSON-escaped, as in the input
check "end: writes breadcrumb" eval 'silent && [ -n "$bc" ] &&
  printf "%s" "$bc" | grep -q "\"branch\":\"main\"" &&
  printf "%s" "$bc" | grep -q "\"uncommitted\":1" &&
  printf "%s" "$bc" | grep -q "\"reason\":\"prompt_input_exit\"" &&
  printf "%s" "$bc" | grep -qF "$want" &&
  [ -z "$(ls .setup/local | grep -v "^breadcrumb.json$")" ]'

new_repo setup; printf 'hooks:\n  enabled: false\n' >> .setup/config.yml
run session-end session-end-exit.json
check "end: hooks.enabled false → no breadcrumb" eval 'silent && [ ! -e .setup/local ]'

# Round trip: commits after now.md, session ends, next session warns.
new_repo setup; echo x > a.txt; commit_at $((now_s - day)) "feat: a"
run session-end session-end-exit.json; run session-start session-start-startup.json
check "round trip: end then start reports the missed wrap" eval 'ok && has "Possible missed wrap" && has "test-session-2.jsonl"'

# Timing: SessionEnd has a ~1.5 s budget.
new_repo setup; t0=$(date +%s)
run session-end session-end-exit.json; t1=$(date +%s)
check "end: finishes well inside the budget (≤1 s here)" eval '[ $((t1 - t0)) -le 1 ]'

rm -rf "$work"
echo "hooks: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
