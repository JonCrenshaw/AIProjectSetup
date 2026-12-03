# PreCompact: print instructions for the compaction summary plus a short git snapshot
# (ADR 0020). On exit 0, stdout becomes summary instructions (capped at 10,000 characters).
# Writes nothing; no network; never blocks. Exit 0 always.
d=$(printf '%s' "$0" | sed 's|\\|/|g')
case $d in */*) ;; *) d=./$d ;; esac
. "${d%/*}/lib.sh"
aips_read_input
aips_start

now=$(aips_now_path)
trigger=$(aips_json_str trigger)

cat <<EOF
AIProjectSetup (PreCompact hook): instructions for this summary.
Keep, in this order:
1. The task in progress and its exact next step, the user's latest instructions, and any question still waiting on the user.
2. Decisions made this session that are not yet in a decision record or $now, and lessons not yet routed. Mark each one "unfiled".
3. Files created or changed this session, and whether each is committed.
4. Results of commands, tests or checks that bear on the next step.
Drop file contents that can be read again and exploration that led nowhere.
$now and the active milestone doc are reloaded after compaction, so don't copy them; say only where this session has moved past them.
EOF

git rev-parse --git-dir >/dev/null 2>&1 || exit 0
branch=$(git symbolic-ref --short -q HEAD || git rev-parse --short HEAD 2>/dev/null)
status=$(git status --short 2>/dev/null)
n=$(printf '%s' "$status" | grep -c .)

echo
printf '%s\n' "Git snapshot at compaction (${trigger:-unknown} trigger):"
printf '%s\n' "- Branch: ${branch:-unknown}"
if [ "$n" -eq 0 ]; then
  printf '%s\n' "- Working tree clean"
else
  printf '%s\n' "- $n uncommitted file(s):"
  printf '%s\n' "$status" | sed -n '1,20s/^/    /p'
  [ "$n" -gt 20 ] && printf '%s\n' "    … and $((n - 20)) more"
fi
log=$(git log -3 --format='    %h %s' 2>/dev/null)
[ -n "$log" ] && { printf '%s\n' "- Last commits:"; printf '%s\n' "$log"; }
exit 0
