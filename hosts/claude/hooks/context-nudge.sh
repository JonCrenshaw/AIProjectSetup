# UserPromptSubmit: context nudge (ADR 0020, 0025, 0026, 0027). Reads the context used % that the
# project's status line records in .setup/local/context.json, or, where no status line runs (the
# desktop app), works it out from the session transcript: the last assistant message's input
# tokens (input + cache creation + cache read) over where compaction starts: context.window,
# else CLAUDE_CODE_AUTO_COMPACT_WINDOW, else by model (near 400k for models with a native 1M
# window, else 200k; 200k for all under CLAUDE_CODE_DISABLE_1M_CONTEXT): the transcript line's
# own model, else the one session-start.sh recorded (ADR 0027, 0028, 0038). Raised to 1000000 once usage passes it.
# At two levels it tells Claude to offer a checkpoint and a fresh session: context.nudge_at (default 60: at the next step boundary)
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
# tokens_of VALUE: a token count from digits or digits with a K/M suffix; empty otherwise.
tokens_of() {
  case $1 in
    ''|*[!0-9kKmM]*|[!0-9]*) ;;
    *[kK]) n=${1%?}; case $n in *[!0-9]*) ;; *) printf '%s' $((n * 1000)) ;; esac ;;
    *[mM]) n=${1%?}; case $n in *[!0-9]*) ;; *) printf '%s' $((n * 1000000)) ;; esac ;;
    *[!0-9]*) ;;
    *) printf '%s' "$1" ;;
  esac
}
# compact_for MODEL: where Claude Code compacts by default for this model: near 400k for the
# families with a native 1M window, else 200k. CLAUDE_CODE_DISABLE_1M_CONTEXT holds those at
# the 200K boundary (ADR 0038); hooks run with Claude Code's environment, settings `env` included.
# Source: https://code.claude.com/docs/en/model-config.md (checked 2026-12-10)
compact_for() {
  case ${CLAUDE_CODE_DISABLE_1M_CONTEXT:-} in
    1|[Tt][Rr][Uu][Ee]|[Yy][Ee][Ss]|[Oo][Nn]) printf '200000'; return ;;
  esac
  case $1 in
    *fable*|*claude-sonnet-[5-9]*|*claude-haiku-5-[5-9]*|*claude-haiku-[6-9]*|\
    *claude-opus-4-[7-9]*|*claude-opus-[5-9]*) printf '400000' ;;
    *) printf '200000' ;;
  esac
}

pct=
if [ -f .setup/local/context.json ]; then
  rec=$(cat .setup/local/context.json)
  [ "$(aips_json_str session_id "$rec")" = "$sid" ] && pct=$(aips_json_num used_percentage "$rec")
fi
if [ -z "$pct" ]; then
  # From the transcript: the last usage block in its final ~2 MB (lines can be 100 KB+).
  tp=$(aips_json_unescape "$(aips_json_str transcript_path)" | sed 's|\\|/|g')
  [ -n "$tp" ] && [ -f "$tp" ] || exit 0
  # Synthetic messages (no API call) are skipped: they carry no real usage or model.
  line=$(tail -c 2000000 "$tp" 2>/dev/null | grep '"usage":{' | grep -v '"model":"<synthetic>"' | tail -n 1)
  u=$(printf '%s\n' "$line" | grep -o '"usage":{[^}]*}' | tail -n 1)
  [ -n "$u" ] || exit 0
  tokens=$(( $(aips_json_num input_tokens "$u") + 0 ))
  tokens=$(( tokens + $(aips_json_num cache_creation_input_tokens "$u") + 0 ))
  tokens=$(( tokens + $(aips_json_num cache_read_input_tokens "$u") + 0 ))
  [ "$tokens" -gt 0 ] || exit 0
  # 100% = where compaction starts (ADR 0027): context.window, else the user's compaction
  # window, else by model, else 200000. The model is the one on that same transcript line (this
  # session's, and the desktop app's SessionStart input has none: ADR 0028), else the last one
  # session-start.sh recorded.
  window=$(aips_config context window '')
  case $window in ''|*[!0-9]*)
    window=$(tokens_of "${CLAUDE_CODE_AUTO_COMPACT_WINDOW:-}")
    if [ -z "$window" ]; then
      model=$(aips_json_str model "$line")
      [ -n "$model" ] || model=$(aips_json_str model "$(cat .setup/local/model.json 2>/dev/null)")
      window=$(compact_for "$model")
    fi
    # Past it: the compaction point was raised some other way (/autocompact).
    [ "$tokens" -gt "$window" ] && [ "$window" -lt 1000000 ] && window=1000000 ;;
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
  printf '%s\n' "AIProjectSetup context nudge: context is ${pct}% of the way to automatic compaction (past the ${urgent_at}% mark), so automatic compaction may come soon. Before more work, tell the user and offer to checkpoint now (the checkpoint skill) and continue in a fresh session; carry on with their message unless they choose to checkpoint."
else
  printf '%s\n' "AIProjectSetup context nudge: context is ${pct}% of the way to automatic compaction (past the ${nudge_at}% mark). Finish the current step, then tell the user and offer to checkpoint and continue in a fresh session. Mention it once; don't interrupt the step."
fi
exit 0
