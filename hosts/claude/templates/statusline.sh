# AIProjectSetup status line (ADR 0024, 0025). Written to .claude/statusline.sh by new-project;
# .claude/settings.json runs it with sh from the repository root.
# Reads Claude Code's status line JSON on stdin; prints one line: model · context used.
# In a set-up project (.setup/ next to .claude/) it also records the session's context used %
# in .setup/local/context.json for the context nudge hook. Only when the value changes, and
# atomically (temp file + mv), since a run can be cancelled midway.
# POSIX sh, no jq. Must stay fast: it runs after every assistant message.
input=$(cat)
model=$(printf '%s' "$input" | tr -d '\n' | sed -n 's/.*"display_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
pct=$(printf '%s' "$input" | tr -d '\n' | sed -n 's/.*"used_percentage"[[:space:]]*:[[:space:]]*\([0-9][0-9.]*\).*/\1/p')
if [ -n "$pct" ]; then ctx="context ${pct%%.*}%"; else ctx="context --"; fi
if [ -n "$model" ]; then printf '%s · %s\n' "$model" "$ctx"; else printf '%s\n' "$ctx"; fi

# Record for the nudge. The project root is two levels up from this script's path.
[ -n "$pct" ] || exit 0
case $0 in */.claude/statusline.sh) root=${0%/.claude/statusline.sh} ;; *) exit 0 ;; esac
[ -d "$root/.setup" ] || exit 0
sid=$(printf '%s' "$input" | tr -d '\n' | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
[ -n "$sid" ] || exit 0
f="$root/.setup/local/context.json"
line="{\"session_id\":\"$sid\",\"used_percentage\":${pct%%.*}}"
old=
[ -f "$f" ] && { read -r old < "$f" || :; }
[ "$old" = "$line" ] && exit 0
[ -d "$root/.setup/local" ] || mkdir -p "$root/.setup/local" 2>/dev/null || exit 0
{ printf '%s\n' "$line" > "$f.$$" && mv -f "$f.$$" "$f"; } 2>/dev/null || rm -f "$f.$$" 2>/dev/null
exit 0
