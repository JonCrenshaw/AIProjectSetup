# SessionEnd: write .setup/local/breadcrumb.json for the next session's missed-wrap check
# (ADR 0020). Must finish inside the ~1.5 s budget: no network, three quick git calls.
# Fields: time, epoch, session_id, reason, branch, head_epoch (HEAD commit time),
# uncommitted (count), transcript_path. Written to a temp file, then moved into place.
d=$(printf '%s' "$0" | sed 's|\\|/|g')
case $d in */*) ;; *) d=./$d ;; esac
. "${d%/*}/lib.sh"
aips_read_input
aips_start

branch=
head_epoch=0
uncommitted=0
if git rev-parse --git-dir >/dev/null 2>&1; then
  branch=$(git symbolic-ref --short -q HEAD || git rev-parse --short HEAD 2>/dev/null)
  head_epoch=$(git log -1 --format=%ct 2>/dev/null || echo 0)
  uncommitted=$(git status --porcelain 2>/dev/null | grep -c .)
fi

mkdir -p .setup/local || exit 0
tmp=.setup/local/breadcrumb.json.$$
printf '{"time":"%s","epoch":%s,"session_id":"%s","reason":"%s","branch":"%s","head_epoch":%s,"uncommitted":%s,"transcript_path":"%s"}\n' \
  "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$(date +%s)" \
  "$(aips_json_str session_id)" "$(aips_json_str reason)" \
  "$(aips_json_escape "$branch")" "${head_epoch:-0}" "${uncommitted:-0}" \
  "$(aips_json_str transcript_path)" > "$tmp" &&
  mv -f "$tmp" .setup/local/breadcrumb.json || rm -f "$tmp"
exit 0
