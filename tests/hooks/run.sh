# Hook tests (ADR 0020), plus the Claude settings templates (ADR 0024).
# Run from the repo root: sh tests/hooks/run.sh
# Each case builds a throwaway git repo, runs a hook with a fixture on stdin and
# CLAUDE_PROJECT_DIR set, and checks the exit code, output and files written.
# Set AIPS_SH to run the hooks with another shell (default sh), e.g. AIPS_SH=dash.
root=$(pwd)
hooks="$root/hosts/claude/hooks"
fx="$root/tests/hooks/fixtures"
work=$(mktemp -d 2>/dev/null || echo "${TMPDIR:-/tmp}/aips-hooks.$$")
pass=0 fail=0
unset CLAUDE_CODE_AUTO_COMPACT_WINDOW CLAUDE_CODE_DISABLE_1M_CONTEXT  # the nudge reads them (ADR 0027, 0038); set only by the cases that test them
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
check "start: status shows branch and now.md age" eval 'ok && has "Branch: main" && has "docs/now.md: last committed 3 day" && has "transcript: /home/u/.claude/projects/p/test-session-1.jsonl" && hasnt "missed wrap"'
new_repo setup; run session-start session-start-windows.json
check "start: Windows transcript path printed unescaped" eval 'ok && printf "%s" "$out" | grep -qF "transcript: C:\Users\u\.claude\projects\D--p\w1.jsonl"'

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

new_repo setup; breadcrumb $((now_s - day)) $((now_s - 3 * day)) 2
run session-start session-start-resume.json
check "start: resume with uncommitted work → work from before the pause, not a missed wrap" eval 'ok && hasnt "missed wrap" && has "Work from before the pause" && has "2 uncommitted" && has "/t/s.jsonl" && has "nothing was missed"'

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

# Feedback offer (P-feedback, ADR 0029).
ymd() { date -d "@$1" +%Y-%m-%d 2>/dev/null || date -r "$1" +%Y-%m-%d; } # local dates, as the hook compares
fblog() { # entries [oldest-days-ago [file]]: a log whose header shows the format (its own "  Sent: no")
  f=${3:-.setup/feedback.md}; mkdir -p "${f%/*}"
  printf '# Process feedback\n\n```markdown\n- YYYY-MM-DD · P-<id> · <v> · <host> · friction\n  What happened (process only): ...\n  Sent: no\n```\n\n## Entries\n' > "$f"
  i=0; while [ $i -lt "$1" ]; do
    [ $i -eq 0 ] && a=${2:-0} || a=0
    printf '\n- %s · P-x · 0.4.2 · Claude Code · friction\n  What happened (process only): quoted "  Sent: no" inline.\n  Sent: no\n' "$(ymd $((now_s - a * day)))" >> "$f"
    i=$((i + 1))
  done
}
snooze() { mkdir -p .setup/local; printf '{"snoozed": "%s", "unsent": %s}\n' "$(ymd $((now_s - $1 * day)))" "$2" > .setup/local/feedback.json; }
fbmode() { printf 'feedback:\n  mode: %s\n' "$1" >> .setup/config.yml; }
start() { run session-start session-start-startup.json; }
offer() { ok && has "Process feedback: $1 unsent entr" && has "Offer send-feedback"; }
no_offer() { ok && has "Branch: main" && hasnt "Process feedback"; }

new_repo setup; start
check "feedback: no log → no offer" no_offer
new_repo setup; fblog 4 10; start
check "feedback: 4 entries, 10 days → no offer (header example and inline quote not counted)" no_offer
new_repo setup; fblog 5 2; start
check "feedback: 5 entries → offer with count and oldest date" eval 'offer 5 && has "in .setup/feedback.md, oldest $(ymd $((now_s - 2 * day)))"'
new_repo setup; fblog 1 30; start
check "feedback: 1 entry 30 days old → offer (days rule)" eval 'offer 1 && has "1 unsent entry "'
new_repo setup; fblog 1 29; start
check "feedback: 1 entry 29 days old → no offer" no_offer
new_repo setup; fblog 5; sed 's/^  Sent: no$/  Sent: yes · https:\/\/e.invalid\/1 · 2026-01-01/' .setup/feedback.md > x && mv x .setup/feedback.md
printf '\n- %s · P-x · 0.4.2 · Claude Code · bug\n  Sent: no\n' "$(ymd "$now_s")" >> .setup/feedback.md; start
check "feedback: sent entries don't count (header line also rewritten here: still 1)" no_offer
new_repo setup; fblog 5; tr -d '\r' < .setup/feedback.md | sed 's/$/\r/' > x && mv x .setup/feedback.md; start
check "feedback: CRLF log still counted" eval 'offer 5'
new_repo setup; fblog 3; printf 'feedback:\n  threshold_entries: 3\n  threshold_days: 7\n' >> .setup/config.yml; start
check "feedback: reads threshold_entries" eval 'offer 3'
new_repo setup; fblog 1 7; printf 'feedback:\n  threshold_days: 7  # weekly\n' >> .setup/config.yml; start
check "feedback: reads threshold_days" eval 'offer 1'
new_repo setup; fblog 5 0 notes/fb.md; printf 'paths:\n  feedback: notes/fb.md\n' >> .setup/config.yml; start
check "feedback: reads paths.feedback" eval 'offer 5 && has "in notes/fb.md"'
for m in private never typo; do
  new_repo setup; fblog 6 40; fbmode $m; start
  check "feedback: mode $m → no offer" no_offer
done
new_repo setup; fblog 5; fbmode ask-every-wrap; start
check "feedback: mode ask-every-wrap → offer at the threshold" eval 'offer 5'
new_repo setup; fblog 4; fbmode ask-every-wrap; start
check "feedback: mode ask-every-wrap below the threshold → no offer (that mode is for wrap)" no_offer
new_repo setup; fblog 5 40; snooze 3 5; start
check "feedback: snoozed at the same count → no offer" no_offer
new_repo setup; fblog 6; snooze 3 5; start
check "feedback: a new entry since the snooze → offer" eval 'offer 6'
new_repo setup; fblog 5; snooze 30 5; start
check "feedback: snooze threshold_days old → offer" eval 'offer 5'
new_repo setup; fblog 5; snooze 29 5; start
check "feedback: snooze 29 days old → no offer" no_offer
new_repo setup; fblog 5; mkdir -p .setup/local; echo 'not json' > .setup/local/feedback.json; start
check "feedback: unreadable snooze file → offer" eval 'offer 5'

out=$(. "$hooks/lib.sh"; for x in 1970-01-01 2000-02-29 2000-03-01 2026-12-04 2026-08-09 bad 2026-1-1; do printf '%s=%s ' "$x" "$(aips_epoch_day "$x")"; done); code=0
check "lib: aips_epoch_day matches known dates, empty for bad input" eval '[ "$out" = "1970-01-01=0 2000-02-29=11016 2000-03-01=11017 2026-12-04=20791 2026-08-09=20674 bad= 2026-1-1= " ]'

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

# --- PreCompact ---
new_repo; run pre-compact pre-compact-manual.json
check "precompact: quiet without .setup/" silent

new_repo setup; printf 'hooks:\n  enabled: false\n' >> .setup/config.yml
run pre-compact pre-compact-manual.json
check "precompact: quiet with hooks.enabled false" silent

new_repo setup; echo x > a.txt
run pre-compact pre-compact-manual.json
check "precompact: instructions and git snapshot" eval 'ok && has "instructions for this summary" && has "unfiled" &&
  has "manual trigger" && has "Branch: main" && has "1 uncommitted file" && has "?? a.txt" && has "docs: now" &&
  [ -z "$(git status --porcelain -- .setup)" ]' # writes nothing

new_repo setup; i=0; while [ $i -lt 25 ]; do echo x > "f$i.txt"; i=$((i + 1)); done
run pre-compact pre-compact-manual.json
check "precompact: long status is cut at 20 lines" eval 'ok && has "25 uncommitted" && has "and 5 more" && [ ${#out} -lt 10000 ]'

new_repo setup; printf 'paths:\n  now: notes/state.md\n' >> .setup/config.yml
run pre-compact pre-compact-manual.json
check "precompact: names paths.now from config" eval 'ok && has "notes/state.md and the active milestone"'

# --- SessionStart compact (reload) ---
new_repo; run session-compact session-start-compact.json
check "reload: quiet without .setup/" silent

new_repo setup; printf 'hooks:\n  enabled: false\n' >> .setup/config.yml
run session-compact session-start-compact.json
check "reload: quiet with hooks.enabled false" silent

new_repo setup; mkdir -p docs/milestones
echo "# M1 old" > docs/milestones/m1-old.md; echo "# M2 current" > docs/milestones/m2-cur.md
printf '# Now\nNext step: XYZZY\n**Milestone:** M2 ([doc](milestones/m2-cur.md#goal)). M1 done ([doc](milestones/m1-old.md)). See [plan](plan.md), [web](https://e.invalid/x.md).\n' > docs/now.md
run session-compact session-start-compact.json
check "reload: prints now.md and the first linked milestone doc" eval 'ok && has "Next step: XYZZY" &&
  has "===== docs/milestones/m2-cur.md (active milestone)" && has "# M2 current" && hasnt "# M1 old"'

new_repo setup; printf '# Now\nNext step: XYZZY\nSee [plan](plan.md).\n' > docs/now.md
run session-compact session-start-compact.json
check "reload: no milestone link → now.md only" eval 'ok && has "XYZZY" && hasnt "active milestone"'

new_repo setup; mkdir -p docs/milestones && echo "# Not here" > docs/milestones/x.md
printf '# Now\n[x](x.md) [y](milestones/missing.md)\n' > docs/now.md; echo "# Wrong dir" > docs/x.md
run session-compact session-start-compact.json
check "reload: ignores links outside paths.milestones and missing files" eval 'ok && hasnt "active milestone"'

new_repo setup; mkdir -p state/ms && echo "# MS custom" > state/ms/m9.md
printf '# State\n[m9](ms/m9.md)\n' > state/now.md
printf 'paths:\n  now: state/now.md\n  milestones: state/ms/\n' >> .setup/config.yml
run session-compact session-start-compact.json
check "reload: reads paths.now and paths.milestones from config" eval 'ok && has "===== state/now.md" && has "# MS custom"'

new_repo setup; mkdir -p docs/milestones; { echo "# M2"; i=0; while [ $i -lt 300 ]; do echo "- log line $i of the milestone"; i=$((i + 1)); done; echo "LAST-MS-LINE"; } > docs/milestones/m2.md
printf '# Now\n[m2](milestones/m2.md)\nNext step: XYZZY\n' > docs/now.md
run session-compact session-start-compact.json
check "reload: big milestone doc is cut at a line, under 10k, with a pointer" eval 'ok && has "XYZZY" && has "# M2" &&
  hasnt "LAST-MS-LINE" && has "read the rest of docs/milestones/m2.md" && [ ${#out} -lt 10000 ]'

new_repo setup; { echo "# Now"; i=0; while [ $i -lt 400 ]; do echo "- state line $i of now"; i=$((i + 1)); done; } > docs/now.md
run session-compact session-start-compact.json
check "reload: big now.md alone stays under 10k" eval 'ok && has "state line 0 " && has "read the rest of docs/now.md" && [ ${#out} -lt 10000 ]'

new_repo setup; rm docs/now.md; run session-compact session-start-compact.json
check "reload: no now.md → quiet" silent

# --- PreToolUse merge guard ---
# A stub gh on PATH: prints $GH_OUT and exits $GH_EXIT, logging its arguments to $work/gh.log.
mkdir -p "$work/bin"
printf '#!/bin/sh\necho "$*" >> "%s/gh.log"\n[ -n "$GH_OUT" ] && echo "$GH_OUT"\nexit "${GH_EXIT:-0}"\n' "$work" > "$work/bin/gh"
chmod +x "$work/bin/gh"
guard() { # command (shell text) → $out, $code; the input JSON is built like Claude Code's ($TOOL, default Bash)
  c=$(printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g' | awk 'NR > 1 { printf "\\n" } { printf "%s", $0 }')
  printf '{"session_id":"s","cwd":"%s","hook_event_name":"PreToolUse","tool_name":"%s","tool_input":{"command":"%s","description":"d"}}\n' "$dir" "${TOOL:-Bash}" "$c" > "$work/in.json"
  rm -f "$work/gh.log"
  out=$(GH_OUT="${GH_OUT-}" GH_EXIT="${GH_EXIT-}" PATH="$work/bin:$PATH" CLAUDE_PROJECT_DIR="$dir" ${AIPS_SH:-sh} "$hooks/merge-guard.sh" < "$work/in.json" 2>&1); code=$?
  unset GH_OUT GH_EXIT TOOL # sh keeps assignments made before a function call
}
blocked() { [ "$code" -eq 2 ] && has "merge guard" && has "wrap"; }
feature() { # [touch]: on branch feat/x with one commit; "touch" also commits a now.md change
  git checkout -q -b feat/x; echo x > a.txt; [ "$1" = touch ] && echo "Next: y" >> docs/now.md
  commit_at "$now_s" "feat: x"
}
gh_log() { cat "$work/gh.log" 2>/dev/null; }

new_repo; feature; guard "gh pr merge --squash"
check "guard: quiet without .setup/" silent

new_repo setup; printf 'hooks:\n  enabled: false\n' >> .setup/config.yml; feature; guard "gh pr merge"
check "guard: off with hooks.enabled false" silent

new_repo setup; printf 'wrap:\n  merge: false\n' >> .setup/config.yml; feature; guard "gh pr merge"
check "guard: off with wrap.merge false" silent

new_repo setup; feature; guard "gh pr merge --squash --delete-branch"
check "guard: blocks with now.md untouched on the branch" eval 'blocked && has "docs/now.md has no committed change on .feat/x. since it left .main."'

new_repo setup; feature touch; guard "gh pr merge --squash --delete-branch"
check "guard: allows with now.md updated on the branch" silent

new_repo setup; feature; echo "Next: y" >> docs/now.md; guard "gh pr merge"
check "guard: blocks when the now.md change is not committed" blocked

new_repo setup; feature; guard "git push -u origin feat/x && gh pr merge --squash"
check "guard: blocks a chained merge" blocked

new_repo setup; feature; guard "git status
gh pr merge"
check "guard: blocks a merge on a second line" blocked

new_repo setup; feature; guard "GH_PROMPT_DISABLED=1 /usr/bin/gh pr merge 2>&1 | tail -3"
check "guard: blocks with an env prefix, a path and a pipe" blocked

new_repo setup; feature; guard "gh pr merge 12 --auto --squash --delete-branch"
check "guard: blocks turning on auto-merge before the wrap" blocked

new_repo setup; feature; bad=
for c in "gh pr merge --help" "gh pr merge -h" "gh pr merge 12 --disable-auto"; do
  guard "$c"; silent || bad="$bad [$c → $code]"
done
out=$bad code=0
check "guard: lets help and turning auto-merge off through" eval '[ -z "$bad" ]'

new_repo setup; feature; bad=
for c in "gh pr view 5" "echo \"gh pr merge\"" "git commit -m 'run gh pr merge later'" "gh pr mergeable" \
         "ghx pr merge" "git merge main" "gh pr create --title \"x; gh pr merge\"" "grep -n merge README.md"; do
  guard "$c"; silent || bad="$bad [$c → $code]"
done
out=$bad code=0
check "guard: ignores look-alike commands" eval '[ -z "$bad" ]'

new_repo setup; feature; TOOL=PowerShell guard "Set-Location \$env:TEMP; & gh.exe pr merge --squash"
check "guard: blocks a PowerShell-tool merge (call operator, gh.exe)" blocked
out=$(cat "$hooks/hooks.json"); code=0
check "guard: hooks.json runs it for both the Bash and PowerShell tools" eval 'has "\"matcher\": \"Bash|PowerShell\"" && has "Bash(gh pr merge \*)" && has "PowerShell(gh pr merge \*)"'
out=$(grep 'merge-guard.sh' "$hooks/hooks.json"); code=0
check "guard: both entries fail open, onFailure continue (ADR 0041)" eval '[ "$(printf "%s\n" "$out" | grep -c "\"onFailure\": \"continue\"")" -eq 2 ]'

new_repo setup; feature; guard "git add \"f\" && gh pr merge -t \"a b\""
check "guard: text between two quoted strings is not taken as quoted" blocked

new_repo setup; feature; guard "git commit -m 'a; b' && gh pr merge --squash"
check "guard: blocks a merge after a single-quoted message" blocked

new_repo setup; guard "gh pr merge"
check "guard: blocks on the base branch itself" eval 'blocked && has "not a feature branch"'

new_repo setup; feature touch; GH_OUT="feat/x main" guard "gh pr merge 7 --squash"
check "guard: PR number for this branch → looks it up and allows" eval 'silent && gh_log | grep -q "^pr view 7 --json headRefName,baseRefName"'

new_repo setup; feature touch; GH_OUT="feat/other main" guard "gh pr merge 7"
check "guard: PR number for another branch → blocks" eval 'blocked && has "is for branch .feat/other." && has "merge it yourself"'

new_repo setup; feature touch; GH_EXIT=1 guard "gh pr merge 7"
check "guard: PR lookup fails → blocks" eval 'blocked && has "could not look up PR .7."'

new_repo setup; feature touch; guard "gh pr merge -t \"Big title here\" --body=x -s"
check "guard: flag values are not taken as the PR" eval 'silent && [ -z "$(gh_log)" ]'

new_repo setup; feature touch; GH_OUT="feat/x main" guard "gh pr merge feat/x -R o/r"
check "guard: --repo is passed to the lookup" eval 'silent && gh_log | grep -q "pr view feat/x --repo o/r"'

new_repo setup; git branch -q -m main master; feature
GH_OUT="feat/x master" guard "gh pr merge 3"
check "guard: base branch from the PR (master)" eval 'blocked && has "since it left .master."'

new_repo setup; mkdir -p notes && git mv docs/now.md notes/state.md && commit_at $((now_s - day)) "docs: move"
printf 'paths:\n  now: notes/state.md\n' >> .setup/config.yml; git add -A && commit_at $((now_s - day)) "chore: cfg"
feature touch; guard "gh pr merge"
check "guard: reads paths.now from config" eval 'blocked && has "notes/state.md has no committed change"'

new_repo setup; git rm -q docs/now.md && commit_at $((now_s - day)) "chore: no now"; feature; guard "gh pr merge"
check "guard: no now.md → allows" silent

# --- Settings templates (ADR 0024) ---
tpl="$root/hosts/claude/templates"
sl() { out=$(printf '%s' "$1" | ${AIPS_SH:-sh} "$tpl/statusline.sh" 2>&1); code=$?; }
sl '{"model":{"id":"m","display_name":"Opus 5.5"},"context_window":{"used_percentage":42.7,"remaining_percentage":57.3}}'
check "statusline: model and whole-number context %" eval 'ok && [ "$out" = "Opus 5.5 · context 42%" ]'
sl '{"model":{"display_name":"Opus"},"context_window":{"used_percentage":null,"remaining_percentage":null}}'
check "statusline: null % early in a session" eval 'ok && [ "$out" = "Opus · context --" ]'
sl '{
  "model": { "display_name": "Sonnet" },
  "context_window": { "used_percentage": 7 }
}'
check "statusline: pretty-printed input" eval 'ok && [ "$out" = "Sonnet · context 7%" ]'
sl ''
check "statusline: empty input still prints a line" eval 'ok && [ "$out" = "context --" ]'


# Status line record for the nudge (ADR 0025): the script copied into a project's .claude/.
slp() { # json → runs the project's copy; $out, $code; $rec = what it recorded
  out=$(printf '%s' "$1" | ${AIPS_SH:-sh} "$dir/.claude/statusline.sh" 2>&1); code=$?
  rec=$(cat "$dir/.setup/local/context.json" 2>/dev/null)
}
sljson() { printf '{"session_id":"%s","model":{"display_name":"M"},"context_window":{"used_percentage":%s}}' "$1" "$2"; }
copy_sl() { mkdir -p .claude && cp "$tpl/statusline.sh" .claude/statusline.sh; }

new_repo; copy_sl; slp "$(sljson s1 61.5)"
check "statusline: no .setup/ → prints, records nothing" eval 'ok && [ "$out" = "M · context 61%" ] && [ ! -e .setup ]'
new_repo setup; copy_sl; slp "$(sljson s1 61.5)"
check "statusline: records session and whole %" eval 'ok && [ "$out" = "M · context 61%" ] && [ "$rec" = "{\"session_id\":\"s1\",\"used_percentage\":61}" ] && [ -z "$(ls .setup/local | grep -v "^context.json$")" ]'
new_repo setup; copy_sl; slp "$(sljson s1 61)"; slp '{"session_id":"s1","context_window":{"used_percentage":null}}'
check "statusline: null % keeps the last record" eval 'ok && [ "$out" = "context --" ] && printf "%s" "$rec" | grep -q "\"used_percentage\":61"'

# --- UserPromptSubmit context nudge (ADR 0025) ---
ctx() { mkdir -p .setup/local; printf '{"session_id":"%s","used_percentage":%s}\n' "$1" "$2" > .setup/local/context.json; }
nudge() { run context-nudge user-prompt-submit.json; }

new_repo; nudge
check "nudge: quiet without .setup/" silent
new_repo setup; nudge
check "nudge: quiet with no record" eval 'silent && [ ! -e .setup/local/nudge.json ]'
new_repo setup; ctx nudge-1 59; nudge
check "nudge: quiet below 60%" silent
new_repo setup; ctx other 75; nudge
check "nudge: ignores another session's record" silent
new_repo setup; ctx nudge-1 63; nudge; first=$out; nudge
check "nudge: once at 60%, not again at the same level" eval 'ok && [ -z "$out" ] && printf "%s" "$first" | grep -q "63% of the way to automatic compaction (past the 60% mark)" && printf "%s" "$first" | grep -q "Finish the current step"'
new_repo setup; ctx nudge-1 63; nudge; ctx nudge-1 75; nudge; second=$out; ctx nudge-1 91; nudge; third=$out; ctx nudge-1 97; nudge
check "nudge: second flag at 90%, then quiet" eval 'ok && [ -z "$second" ] && [ -z "$out" ] && printf "%s" "$third" | grep -q "91% of the way to automatic compaction (past the 90% mark)" && printf "%s" "$third" | grep -q "checkpoint now"'
new_repo setup; ctx nudge-1 95; nudge
check "nudge: jumping past 90% gives only the urgent message" eval 'ok && has "past the 90% mark" && hasnt "60% mark"'
new_repo setup; ctx nudge-1 92; nudge; ctx nudge-1 20; nudge; low=$out; ctx nudge-1 65; nudge
check "nudge: falls back after compaction, nudges again on the next climb" eval 'ok && [ -z "$low" ] && has "past the 60% mark"'
new_repo setup; ctx nudge-1 92; nudge; ctx nudge-1 70; nudge; mid=$out; ctx nudge-1 90; nudge
check "nudge: drop from 90s to 70s re-arms only the urgent flag" eval 'ok && [ -z "$mid" ] && has "past the 90% mark"'
new_repo setup; printf 'context:\n  nudge_at: 40\n  urgent_at: 75  # earlier\n' >> .setup/config.yml; ctx nudge-1 45; nudge
check "nudge: reads context.nudge_at" eval 'ok && has "past the 40% mark"'
new_repo setup; printf 'context:\n  nudge_at: off\n' >> .setup/config.yml; ctx nudge-1 70; nudge; quiet=$out; ctx nudge-1 93; nudge
check "nudge: nudge_at off → only the 90% flag" eval 'ok && [ -z "$quiet" ] && has "past the 90% mark"'
new_repo setup; printf 'context:\n  nudge_at: off\n  urgent_at: off\n' >> .setup/config.yml; ctx nudge-1 99; nudge
check "nudge: both off → silent" silent
new_repo setup; printf 'context:\n  nudge_at: lots\n' >> .setup/config.yml; ctx nudge-1 70; nudge
check "nudge: unreadable value turns that flag off, no error" silent
new_repo setup; printf 'hooks:\n  enabled: false\n' >> .setup/config.yml; ctx nudge-1 95; nudge
check "nudge: hooks.enabled false → silent" silent

# No status line (desktop app): the % comes from the transcript's last usage block (ADR 0026).
tnudge() { # cache creation, cache read [model [synth]]: two assistant turns; model goes on the last; synth adds a later synthetic one
  printf '{"type":"assistant","message":{"usage":{"input_tokens":5,"cache_read_input_tokens":1000,"output_tokens":9}}}\n' > "$work/t.jsonl"
  m=; [ -n "${3:-}" ] && m="\"model\":\"$3\","
  printf '{"type":"assistant","message":{%s"usage":{"input_tokens":2,"cache_creation_input_tokens":%s,"cache_read_input_tokens":%s,"output_tokens":7}}}\n' "$m" "$1" "$2" >> "$work/t.jsonl"
  [ -n "${4:-}" ] && printf '{"type":"assistant","message":{"model":"<synthetic>","usage":{"input_tokens":0,"output_tokens":0}}}\n' >> "$work/t.jsonl"
  printf '{"session_id":"nudge-1","transcript_path":"%s","hook_event_name":"UserPromptSubmit","prompt":"go"}\n' "$work/t.jsonl" > "$work/in.json"
  out=$(CLAUDE_PROJECT_DIR="$dir" ${AIPS_SH:-sh} "$hooks/context-nudge.sh" < "$work/in.json" 2>&1); code=$?
}
new_repo setup; tnudge 1000 120000
check "transcript: 121,002 of 200k → 60% flag" eval 'ok && has "60% of the way to automatic compaction (past the 60% mark)"'
new_repo setup; tnudge 1000 100000
check "transcript: below 60% → silent" silent
new_repo setup; tnudge 0 450000
check "transcript: past 200k with no window key → reads it as 1M (45%, silent)" silent
new_repo setup; printf 'context:\n  window: 1000000\n' >> .setup/config.yml; tnudge 0 650000
check "transcript: reads context.window" eval 'ok && has "65% of the way"'
new_repo setup; ctx nudge-1 30; tnudge 0 190000
check "transcript: a status line record for this session wins" silent
new_repo setup; printf '{"session_id":"nudge-1","transcript_path":"%s/none.jsonl"}\n' "$work" > "$work/in.json"
out=$(CLAUDE_PROJECT_DIR="$dir" ${AIPS_SH:-sh} "$hooks/context-nudge.sh" < "$work/in.json" 2>&1); code=$?
check "transcript: missing file → silent" silent

# 100% = where compaction starts (ADR 0027): by model, or the user's compaction window.
mdl() { mkdir -p .setup/local; printf '{"session_id":"earlier","model":"%s"}\n' "$1" > .setup/local/model.json; }
new_repo setup; mdl claude-opus-5-5; tnudge 0 250000
check "compaction: native 1M model (Opus 5.5) → 400k, 250k is 62%" eval 'ok && has "62% of the way to automatic compaction (past the 60% mark)"'
new_repo setup; mdl claude-opus-5-5; tnudge 0 130000
check "compaction: native 1M model, 130k → silent (not 65% of 200k)" silent
new_repo setup; mdl us.anthropic.claude-sonnet-5-5-v1; tnudge 0 370000
check "compaction: provider-prefixed Sonnet 5.5 → 400k, 370k is urgent" eval 'ok && has "92% of the way" && has "past the 90% mark"'
new_repo setup; mdl claude-sonnet-4-6; tnudge 0 130000
check "compaction: 200k model → 200k, 130k is 65%" eval 'ok && has "65% of the way"'
new_repo setup; tnudge 0 180000 claude-mythos-5-2
check "compaction: Mythos (1M, off the 400K list) → 1M, 180k silent (not 90% of 200k)" silent
new_repo setup; mdl claude-mythos-5; tnudge 0 650000
check "compaction: recorded Mythos → 1M, 650k is 65%" eval 'ok && has "65% of the way"'
new_repo setup; mdl claude-opus-5-5; tnudge 0 450000
check "compaction: past 400k (raised another way) → read as 1M, silent" silent
new_repo setup; CLAUDE_CODE_AUTO_COMPACT_WINDOW=500k; export CLAUDE_CODE_AUTO_COMPACT_WINDOW
tnudge 0 300000; unset CLAUDE_CODE_AUTO_COMPACT_WINDOW
check "compaction: CLAUDE_CODE_AUTO_COMPACT_WINDOW=500k → 300k is 60%" eval 'ok && has "60% of the way"'
new_repo setup; printf 'context:\n  window: 1000000\n' >> .setup/config.yml; mdl claude-opus-5-5
CLAUDE_CODE_AUTO_COMPACT_WINDOW=1M; export CLAUDE_CODE_AUTO_COMPACT_WINDOW
tnudge 0 300000; unset CLAUDE_CODE_AUTO_COMPACT_WINDOW
check "compaction: context.window wins over the env var and the model (30%, silent)" silent
new_repo setup; CLAUDE_CODE_AUTO_COMPACT_WINDOW=lots; export CLAUDE_CODE_AUTO_COMPACT_WINDOW
tnudge 1000 120000; unset CLAUDE_CODE_AUTO_COMPACT_WINDOW
check "compaction: unreadable env var ignored → 200k default" eval 'ok && has "60% of the way"'
# CLAUDE_CODE_DISABLE_1M_CONTEXT holds native 1M models at 200k (ADR 0038).
d1m() { CLAUDE_CODE_DISABLE_1M_CONTEXT=$1; export CLAUDE_CODE_DISABLE_1M_CONTEXT; shift; tnudge "$@"; unset CLAUDE_CODE_DISABLE_1M_CONTEXT; }
new_repo setup; mdl claude-opus-5-5; d1m 1 0 130000
check "disable 1M: =1 on Opus 5.5 → 200k, 130k is 65%" eval 'ok && has "65% of the way"'
new_repo setup; d1m true 0 185000 claude-fable-5-2
check "disable 1M: =true on a transcript Fable model → 200k, 185k is urgent" eval 'ok && has "92% of the way" && has "past the 90% mark"'
new_repo setup; mdl claude-opus-5-5; d1m 0 0 130000
check "disable 1M: =0 → still 400k, 130k silent" silent
new_repo setup; d1m 1 0 130000 claude-mythos-5-2
check "disable 1M: Mythos held at 200k, 130k is 65%" eval 'ok && has "65% of the way"'
new_repo setup; mdl claude-opus-5-5; CLAUDE_CODE_AUTO_COMPACT_WINDOW=500k; export CLAUDE_CODE_AUTO_COMPACT_WINDOW
d1m 1 0 130000; unset CLAUDE_CODE_AUTO_COMPACT_WINDOW
check "disable 1M: CLAUDE_CODE_AUTO_COMPACT_WINDOW=500k capped at 200k (130k is 65%, not 26%) (ADR 0042)" eval 'ok && has "65% of the way"'
new_repo setup; mdl claude-opus-5-5; CLAUDE_CODE_AUTO_COMPACT_WINDOW=150000; export CLAUDE_CODE_AUTO_COMPACT_WINDOW
d1m 1 0 100000; unset CLAUDE_CODE_AUTO_COMPACT_WINDOW
check "disable 1M: CLAUDE_CODE_AUTO_COMPACT_WINDOW below 200k kept (100k of 150k, 66%)" eval 'ok && has "66% of the way"'
new_repo setup; CLAUDE_CODE_AUTO_COMPACT_WINDOW=50000; export CLAUDE_CODE_AUTO_COMPACT_WINDOW
tnudge 0 65000; unset CLAUDE_CODE_AUTO_COMPACT_WINDOW
check "compaction: CLAUDE_CODE_AUTO_COMPACT_WINDOW below 100k read as 100k (65k is 65%) (ADR 0042)" eval 'ok && has "65% of the way"'
aw() { CLAUDE_CODE_AUTO_COMPACT_WINDOW=$1; export CLAUDE_CODE_AUTO_COMPACT_WINDOW; shift; tnudge "$@"; unset CLAUDE_CODE_AUTO_COMPACT_WINDOW; }
new_repo setup; aw 500k 0 130000 claude-sonnet-4-5-20250929
check "compaction: 500k on a 200K model (Sonnet 4.5) capped at 200k (130k is 65%) (ADR 0042)" eval 'ok && has "65% of the way"'
new_repo setup; aw 500k 0 300000 us.anthropic.claude-opus-4-6-v1
check "compaction: 500k on Opus 4.6 (1M with [1m]) not capped (300k is 60%)" eval 'ok && has "60% of the way"'
new_repo setup; mdl 'claude-sonnet-4-5[1m]'; aw 500k 0 300000
check "compaction: a [1m] model ID is not capped (60%)" eval 'ok && has "60% of the way"'
new_repo setup; aw 500k 0 300000 claude-nova-1
check "compaction: an unrecognized model is not capped (60%)" eval 'ok && has "60% of the way"'
new_repo setup; CLAUDE_CODE_AUTO_COMPACT_WINDOW=0; export CLAUDE_CODE_AUTO_COMPACT_WINDOW
tnudge 1000 120000; unset CLAUDE_CODE_AUTO_COMPACT_WINDOW
check "compaction: CLAUDE_CODE_AUTO_COMPACT_WINDOW=0 ignored → 200k default (60%)" eval 'ok && has "60% of the way"'
new_repo setup; printf 'context:
  window: 1000000
' >> .setup/config.yml; mdl claude-opus-5-5; d1m 1 0 300000
check "disable 1M: context.window still wins (30%, silent)" silent

# The transcript line's own model (ADR 0028): the desktop app's SessionStart input has none.
new_repo setup; tnudge 0 250000 claude-opus-5-5
check "compaction: no record, transcript model Opus 5.5 → 400k, 250k is 62%" eval 'ok && has "62% of the way"'
new_repo setup; mdl claude-opus-5-5; tnudge 0 130000 claude-sonnet-4-6
check "compaction: transcript model wins over the record (200k model, 65%)" eval 'ok && has "65% of the way"'
new_repo setup; mdl claude-opus-5-5; tnudge 0 250000
check "compaction: no model on the line → falls back to the record (62%)" eval 'ok && has "62% of the way"'
new_repo setup; tnudge 0 250000 claude-opus-5-5 synth
check "compaction: a later synthetic message is skipped (62%)" eval 'ok && has "62% of the way"'
new_repo setup; printf 'context:\n  window: 1000000\n' >> .setup/config.yml; tnudge 0 300000 claude-sonnet-4-6
check "compaction: context.window wins over the transcript model (30%, silent)" silent
new_repo setup; run session-start session-start-startup.json
check "start: records the input's model for the nudge" eval 'ok && grep -q "\"model\":\"test-model\"" .setup/local/model.json && grep -q "test-session-1" .setup/local/model.json'
new_repo setup; mdl claude-opus-5-5; printf '{"session_id":"c1","source":"clear"}\n' > "$work/in.json"
out=$(CLAUDE_PROJECT_DIR="$dir" ${AIPS_SH:-sh} "$hooks/session-start.sh" < "$work/in.json" 2>&1); code=$?
check "start: no model in the input → keeps the last one recorded" eval 'ok && grep -q "claude-opus-5-5" .setup/local/model.json'
new_repo; run session-start session-start-startup.json
check "start: quiet without .setup/ → writes no model file" eval 'silent && [ ! -e .setup/local/model.json ]'

# Round trip: status line records, hook nudges.
new_repo setup; copy_sl; slp "$(sljson nudge-1 66.2)"; nudge
check "round trip: status line record → nudge" eval 'ok && has "66% of the way"'

out=$(sed -n '/"allow"/,/\]/p' "$tpl/settings.json"); code=0
check "settings: allowlist has nothing outward-facing or committing" eval '[ -n "$out" ] && ! printf "%s" "$out" | grep -Eq " push|git merge[ )]|pr (merge|create|comment|review|close|edit)|release|publish|issue|repo (create|edit|delete)|commit|checkout|reset|rebase|delete|gh api|\((git|gh) \*|Bash\(\*|Bash\)"'
out=$(cat "$tpl/settings.json"); code=0
check "settings: no deny rules; status line runs the copied script" eval 'hasnt "\"deny\"" && has ".claude/statusline.sh"'

# Line endings: a CRLF script fails under dash ("word unexpected"). Windows editors and Python's
# open(..., 'w') write CRLF, and .gitattributes only fixes it at commit, not in the working copy.
out=$(grep -l "$(printf '\r')" "$hooks"/* "$tpl"/* "$root"/tests/hooks/*.sh "$root"/tests/hooks/fixtures/* 2>/dev/null); code=0
check "line endings: hook, template and test files are LF" eval '[ -z "$out" ]'

# Timing: SessionEnd has a ~1.5 s budget.
new_repo setup; t0=$(date +%s)
run session-end session-end-exit.json; t1=$(date +%s)
check "end: finishes well inside the budget (≤1 s here)" eval '[ $((t1 - t0)) -le 1 ]'

rm -rf "$work"
echo "hooks: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
