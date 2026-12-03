# UserPromptSubmit: context nudge (ADR 0020, 0025, 0026). Reads the context used % that the
# project's status line records in .setup/local/context.json, or, where no status line runs (the
# desktop app), works it out from the session transcript: the last assistant message's input
# tokens (input + cache creation + cache read) over context.window (default 200000, raised to
# 1000000 once usage passes it while the key is unset). At two levels it tells Claude to offer
# a checkpoint and a fresh session: context.nudge_at (default 60: at the next step boundary)
# and context.urgent_at (default 90: now). Each level speaks once as usage climbs past it;
# the level reached is kept per session_id in .setup/local/nudge.json. When usage falls back
# (after compaction), the stored level falls with it, so a later climb nudges again.
# Silent when neither source gives a figure for this session. Never blocks.
# `off` (or 0) turns a level off.
d=$(printf '%s' "$0" | sed 's|\\|/|g')
case $d in */*) ;; *) d=./$d ;; esac
. "${d%/*}/lib.sh"
aips_read_input
aips_start

sid=$(aips_json_str session_id)
[ -n "$sid" ] || exit 0
pct=
if [ -f .setup/local/context.json ]; then
  rec=$(cat .setup/local/context.json)
  [ "$(aips_json_str session_id "$rec")" = "$sid" ] && pct=$(aips_json_num used_percentage "$rec")
fi
if [ -z "$pct" ]; then
  # From the transcript: the last usage block in its final ~2 MB (lines can be 100 KB+).
  tp=$(aips_json_unescape "$(aips_json_str transcript_path)" | sed 's|\\|/|g')
  [ -n "$tp" ] && [ -f "$tp" ] || exit 0
  u=$(tail -c 2000000 "$tp" 2>/dev/null | grep -o '"usage":{[^}]*}' | tail -n 1)
  [ -n "$u" ] || exit 0
  tokens=$(( $(aips_json_num input_tokens "$u") + 0 ))
  tokens=$(( tokens + $(aips_json_num cache_creation_input_tokens "$u") + 0 ))
  tokens=$(( tokens + $(aips_json_num cache_read_input_tokens "$u") + 0 ))
  [ "$tokens" -gt 0 ] || exit 0
  window=$(aips_config context window '')
  case $window in
    ''|*[!0-9]*) window=200000; [ "$tokens" -gt "$window" ] && window=1000000 ;;
  esac
  [ "$window" -gt 0 ] || exit 0
  pct=$(( tokens * 100 / window ))
fi

# level_at VALUE: a threshold as a whole number 1-100, or empty when off or unreadable.
level_at() {
  case $1 in
    ''|*[!0-9]*) ;;
    *) [ "$1" -ge 1 ] && [ "$1" -le 100 ] && printf '%s' "$1" ;;
  esac
}
nudge_at=$(level_at "$(aips_config context nudge_at 60)")
urgent_at=$(level_at "$(aips_config context urgent_at 90)")

level=0
if [ -n "$urgent_at" ] && [ "$pct" -ge "$urgent_at" ]; then level=2
elif [ -n "$nudge_at" ] && [ "$pct" -ge "$nudge_at" ]; then level=1
fi

prev=0
if [ -f .setup/local/nudge.json ]; then
  st=$(cat .setup/local/nudge.json)
  if [ "$(aips_json_str session_id "$st")" = "$sid" ]; then
    prev=$(aips_json_num level "$st")
    prev=${prev:-0}
  fi
fi
[ "$level" = "$prev" ] && exit 0

[ -d .setup/local ] || mkdir -p .setup/local 2>/dev/null || exit 0
tmp=.setup/local/nudge.json.$$
printf '{"session_id":"%s","level":%s}\n' "$sid" "$level" > "$tmp" &&
  mv -f "$tmp" .setup/local/nudge.json || { rm -f "$tmp"; exit 0; }

[ "$level" -gt "$prev" ] || exit 0
if [ "$level" -eq 2 ]; then
  printf '%s\n' "AIProjectSetup context nudge: context is ${pct}% full (past the ${urgent_at}% mark), so automatic compaction may come soon. Before more work, tell the user and offer to checkpoint now (the checkpoint skill) and continue in a fresh session; carry on with their message unless they choose to checkpoint."
else
  printf '%s\n' "AIProjectSetup context nudge: context is ${pct}% full (past the ${nudge_at}% mark). Finish the current step, then tell the user and offer to checkpoint and continue in a fresh session. Mention it once; don't interrupt the step."
fi
exit 0
