# SessionStart (startup, resume, clear): print a short status for the start steps (ADR 0020).
# Stdout is added to Claude's context. No network. Exit 0 always. Writes only
# .setup/local/model.json: the input's model, when it has one, for the context nudge (ADR 0027).
# Prints: branch and uncommitted count; when paths.now was last committed and commits since;
# and a missed-wrap warning when .setup/local/breadcrumb.json (session-end.sh) is newer than
# now.md's last commit and shows uncommitted files or commits after it, and now.md isn't
# changed in the working tree. (now.md = the file at paths.now.) Then a line asking for the
# send-feedback offer when unsent process feedback is at the threshold. Last, this session's
# transcript path: the recovery reader finds earlier transcripts next to it and skips it (ADR 0023).
d=$(printf '%s' "$0" | sed 's|\\|/|g')
case $d in */*) ;; *) d=./$d ;; esac
. "${d%/*}/lib.sh"
aips_read_input
aips_start

now=$(aips_now_path)
git rev-parse --git-dir >/dev/null 2>&1 && in_git=1 || in_git=

branch=
uncommitted=0
if [ -n "$in_git" ]; then
  branch=$(git symbolic-ref --short -q HEAD || git rev-parse --short HEAD 2>/dev/null)
  uncommitted=$(git status --porcelain 2>/dev/null | grep -c .)
fi

printf '%s\n' "AIProjectSetup status (SessionStart hook; input for the start steps, not a task):"
if [ -n "$in_git" ]; then
  line="- Branch: ${branch:-unknown}"
  [ "$uncommitted" -gt 0 ] && line="$line · $uncommitted uncommitted file(s)"
  printf '%s\n' "$line"
fi

# now.md: when it last changed, and work since then.
now_epoch=0
now_dirty=
if [ -f "$now" ]; then
  if [ -n "$in_git" ]; then
    [ -n "$(git status --porcelain -- "$now" 2>/dev/null)" ] && now_dirty=1
    now_commit=$(git log -1 --format=%H -- "$now" 2>/dev/null)
    [ -n "$now_commit" ] && now_epoch=$(git log -1 --format=%ct "$now_commit")
  fi
  if [ -n "$now_dirty" ]; then
    printf '%s\n' "- $now: changed and not yet committed"
  elif [ "$now_epoch" -gt 0 ]; then
    days=$(( ( $(date +%s) - now_epoch ) / 86400 ))
    since=$(git rev-list --count "$now_commit..HEAD" 2>/dev/null || echo 0)
    line="- $now: last committed $days day(s) ago"
    [ "$since" -gt 0 ] && line="$line; $since commit(s) on this branch since then"
    printf '%s\n' "$line"
  else
    printf '%s\n' "- $now: never committed"
  fi
fi

# Missed wrap: the last session ended (breadcrumb) after now.md last changed, and left
# commits or uncommitted changes newer than now.md. On a resume (input source "resume") it's
# worded as work from before the pause, since this session may be the one that did it.
bc=.setup/local/breadcrumb.json
if [ -f "$bc" ] && [ -f "$now" ] && [ -z "$now_dirty" ]; then
  b=$(cat "$bc")
  b_epoch=$(aips_json_num epoch "$b")
  b_head=$(aips_json_num head_epoch "$b")
  b_dirty=$(aips_json_num uncommitted "$b")
  if [ "${b_epoch:-0}" -gt "$now_epoch" ] &&
     { [ "${b_dirty:-0}" -gt 0 ] || [ "${b_head:-0}" -gt "$now_epoch" ]; }; then
    ended="ended $(aips_json_str time "$b") on $(aips_json_str branch "$b")"
    left="${b_dirty:-0} uncommitted file(s) at exit$( [ "${b_head:-0}" -gt "$now_epoch" ] && echo ', commits after the last now.md change')"
    if [ "$(aips_json_str source)" = resume ]; then
      # A resumed session may be the one that did the work (feedback #44): don't call it missed.
      printf '%s\n' "- Work from before the pause: this session was resumed, and the last session to end ($ended) left work newer than $now: $left."
      printf '%s\n' "  Its transcript: $(aips_json_unescape "$(aips_json_str transcript_path "$b")")"
      printf '%s\n' "  If this session did that work, nothing was missed: carry on. Otherwise offer a recovery checkpoint (start step 3)."
    else
      printf '%s\n' "- Possible missed wrap: the last session ($ended) left work newer than $now: $left."
      printf '%s\n' "  Its transcript: $(aips_json_unescape "$(aips_json_str transcript_path "$b")")"
      printf '%s\n' "  Offer a recovery checkpoint (start step 3)."
    fi
  fi
fi

# Unsent process feedback at the send threshold (P-feedback "Counting", "Offer and snooze";
# ADR 0029). Unsent = lines exactly "  Sent: no" after "## Entries"; the oldest date is on
# the "- YYYY-MM-DD ·" line opening its entry. Silent below the threshold, in private or
# never mode (or a mode it doesn't know), and while .setup/local/feedback.json's snooze runs.
fb_mode=$(aips_config feedback mode threshold)
fb_log=$(aips_config paths feedback .setup/feedback.md)
case $fb_mode in threshold|ask-every-wrap) [ -f "$fb_log" ] || fb_mode= ;; *) fb_mode= ;; esac
if [ -n "$fb_mode" ]; then
  set -- $(awk '{ sub(/\r$/, "") }
    /^## Entries[ \t]*$/ { e = 1; next }
    !e { next }
    /^- [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9] / { d = substr($0, 3, 10) }
    $0 == "  Sent: no" { n++; if (d != "" && (o == "" || d < o)) o = d }
    END { print n + 0, o }' "$fb_log")
  fb_unsent=$1 fb_oldest=${2-}
  fb_n=$(aips_config feedback threshold_entries 5)
  fb_days=$(aips_config feedback threshold_days 30)
  case $fb_n in ''|*[!0-9]*) fb_n=5 ;; esac
  case $fb_days in ''|*[!0-9]*) fb_days=30 ;; esac
  today=$(aips_epoch_day "$(date +%Y-%m-%d)") # local calendar day, as the log's dates are written
  fb_age=
  [ -n "$fb_oldest" ] && fb_age=$(aips_epoch_day "$fb_oldest") && [ -n "$fb_age" ] && fb_age=$((today - fb_age))
  fb_due=
  if [ "$fb_unsent" -gt 0 ]; then
    [ "$fb_unsent" -ge "$fb_n" ] && fb_due=1
    [ -n "$fb_age" ] && [ "$fb_age" -ge "$fb_days" ] && fb_due=1
  fi
  # Snooze ("not now"): ends when the count rises above the snoozed count, or threshold_days on.
  if [ -n "$fb_due" ] && [ -f .setup/local/feedback.json ]; then
    s=$(cat .setup/local/feedback.json)
    s_day=$(aips_epoch_day "$(aips_json_str snoozed "$s")")
    s_unsent=$(aips_json_num unsent "$s")
    [ -n "$s_day" ] && [ -n "$s_unsent" ] && [ "$fb_unsent" -le "$s_unsent" ] &&
      [ $((today - s_day)) -lt "$fb_days" ] && fb_due=
  fi
  if [ -n "$fb_due" ]; then
    printf '%s\n' "- Process feedback: $fb_unsent unsent entr$( [ "$fb_unsent" -eq 1 ] && echo y || echo ies) in $fb_log$( [ -n "$fb_oldest" ] && echo ", oldest $fb_oldest"), at the send threshold. Offer send-feedback (start step 4)."
  fi
fi

tp=$(aips_json_unescape "$(aips_json_str transcript_path)")
[ -n "$tp" ] && printf '%s\n' "- This session's transcript: $tp"

# The model, for the context nudge: where compaction starts depends on it (ADR 0027).
model=$(aips_json_str model)
if [ -n "$model" ] && { [ -d .setup/local ] || mkdir -p .setup/local 2>/dev/null; }; then
  printf '{"session_id":"%s","model":"%s"}\n' "$(aips_json_str session_id)" "$model" > .setup/local/model.json.$$ &&
    mv -f .setup/local/model.json.$$ .setup/local/model.json || rm -f .setup/local/model.json.$$
fi
exit 0
