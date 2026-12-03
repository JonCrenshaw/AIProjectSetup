# SessionStart (compact): reload now.md and the active milestone doc after compaction
# (ADR 0020). Stdout is added to Claude's context. Writes nothing; no network. Exit 0 always.
# Active milestone doc: the first link in now.md that resolves to a file in paths.milestones
# (the skills say only "the milestone doc now.md links"; this picks one when several are linked).
d=$(printf '%s' "$0" | sed 's|\\|/|g')
case $d in */*) ;; *) d=./$d ;; esac
. "${d%/*}/lib.sh"
aips_read_input
aips_start

now=$(aips_now_path)
[ -f "$now" ] || exit 0
ms_dir=$(cd "$(aips_config paths milestones docs/milestones/)" 2>/dev/null && pwd -P)

# milestone_doc: print the path (relative to the project) of the first linked milestone doc.
milestone_doc() {
  [ -n "$ms_dir" ] || return 0
  base=$(dirname "$now")
  grep -oE '\]\([^) ]+\)' "$now" | sed 's/^](//; s/)$//; s/#.*//' | while read -r t; do
    case $t in ''|*://*|/*) continue ;; *.md) ;; *) continue ;; esac
    [ -f "$base/$t" ] || continue
    [ "$(cd "$(dirname "$base/$t")" && pwd -P)" = "$ms_dir" ] || continue
    printf '%s\n' "$base/$t" | sed 's|^\./||; s|/\./|/|g'
    break
  done
}
ms=$(milestone_doc)

# Output over 10,000 characters is saved to a file and only a ~2 KB preview reaches the
# context (seen live in PR 4), so stay under a budget: whole lines only, then a pointer.
budget=9000
emit() { # file max: print the lines of file that fit in max characters, then a note if cut
  awk -v max="$2" -v f="$1" '{ n += length($0) + 1; if (n > max) { cut = 1; exit } print }
    END { if (cut) print "[... cut to stay under the hook output limit; read the rest of " f " from disk]" }' "$1"
}
head=$(
  printf '%s\n' "AIProjectSetup reload after compaction (SessionStart hook; project state to read, not a new task):"
  printf '%s\n' "Carry on with the task from the summary. These files are the saved state; where the summary is newer, the summary wins."
  echo
  printf '%s\n' "===== $now ====="
  emit "$now" $((budget - 500))
)
printf '%s
' "$head"
if [ -n "$ms" ]; then
  left=$((budget - ${#head} - 200))
  echo
  printf '%s\n' "===== $ms (active milestone) ====="
  if [ "$left" -gt 300 ]; then emit "$ms" "$left"; else printf '%s\n' "[not shown, to stay under the hook output limit; read $ms from disk]"; fi
fi
exit 0
