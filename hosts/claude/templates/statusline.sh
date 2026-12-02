# AIProjectSetup status line (ADR 0024). Written to .claude/statusline.sh by new-project;
# .claude/settings.json runs it with sh from the repository root.
# Reads Claude Code's status line JSON on stdin; prints one line: model · context used.
# POSIX sh, no jq. Must stay fast: it runs after every assistant message.
input=$(cat)
model=$(printf '%s' "$input" | tr -d '\n' | sed -n 's/.*"display_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
pct=$(printf '%s' "$input" | tr -d '\n' | sed -n 's/.*"used_percentage"[[:space:]]*:[[:space:]]*\([0-9][0-9.]*\).*/\1/p')
if [ -n "$pct" ]; then ctx="context ${pct%%.*}%"; else ctx="context --"; fi
if [ -n "$model" ]; then printf '%s · %s\n' "$model" "$ctx"; else printf '%s\n' "$ctx"; fi
