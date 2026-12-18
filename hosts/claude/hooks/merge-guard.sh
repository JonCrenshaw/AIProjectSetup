# PreToolUse (Bash or PowerShell tool) merge guard (ADR 0020): block `gh pr merge` until the wrap has updated
# paths.now on the branch (`--auto` included; `--help`, `-h` and `--disable-auto` pass). Exit 2 blocks, with the reason on stderr for Claude; exit 0 allows.
# hooks.json only starts it for `gh pr merge` (`if`), but it checks the command itself too.
# Runs git at the top level of the input's cwd (a worktree session's checkout).
# Writes nothing. Its only network call is a read-only `gh pr view` when the command names a PR.
d=$(printf '%s' "$0" | sed 's|\\|/|g')
case $d in */*) ;; *) d=./$d ;; esac
. "${d%/*}/lib.sh"
aips_read_input
case $AIPS_INPUT in *merge*) ;; *) exit 0 ;; esac # fast path: not a merge
aips_start
case $(aips_config wrap merge true) in
  false|False|FALSE|no|off) exit 0 ;; # the user merges by hand; the wrap doesn't
esac

# The command, unescaped enough to read. Inside quotes, spaces and separators become _ and the
# quotes go (so `echo "gh pr merge"` is not a merge, and `-t "a title"` stays one word). Then
# it is split into one simple command per line at ; & | ( ) ` { } and newlines. Quotes are
# tracked left to right (awk), so text between two quoted strings stays unquoted.
# Known gap: a merge inside "$(…)" in double quotes is not seen.
cmd=$(aips_json_str command | sed 's/\\\\/\\/g; s/\\"/"/g; s/\\[nrt]/;/g')
segs=$(printf '%s\n' "$cmd" | awk '{
  out = ""; q = ""
  for (i = 1; i <= length($0); i++) {
    c = substr($0, i, 1)
    if (q == "") { if (c == "\"" || c == "'\''") { q = c; continue } }
    else if (c == q) { q = ""; continue }
    else if (c ~ /[[:space:];&|()`{}]/) c = "_"
    out = out c
  }
  print out
}' | tr ';&|()`{}' '\n\n\n\n\n\n\n\n')
merge=$(printf '%s\n' "$segs" |
  sed -nE 's/^[[:space:]]*(sudo[[:space:]]+|command[[:space:]]+|[A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*[[:space:]]+)*([^[:space:]]*\/)?gh(\.exe)?[[:space:]]+pr[[:space:]]+merge([[:space:]]+(.*))?$/merge \5/p' |
  sed -n '1p')
[ -n "$merge" ] || exit 0
# Help and turning auto-merge off never merge (ADR 0047).
case " $merge " in *" --help "*|*" -h "*|*" --disable-auto "*) exit 0 ;; esac

block() {
  printf 'AIProjectSetup merge guard: %s\n' "$1" >&2
  printf 'Run the wrap steps first (update %s, check the docs, commit, push), then merge.\n' "$now" >&2
  exit 2
}

now=$(aips_now_path)
# Work in the checkout the command runs in (a worktree session's cwd), at its top level.
cwd=$(aips_json_str cwd | sed 's/\\\\/\\/g')
[ -n "$cwd" ] && [ -d "$cwd" ] && cd "$cwd" 2>/dev/null
top=$(git rev-parse --show-toplevel 2>/dev/null) || exit 0
cd "$top" || exit 0
[ -f "$now" ] || exit 0 # no now.md: nothing to guard
branch=$(git symbolic-ref --short -q HEAD)

# Arguments after `merge`: the PR (number, URL or branch) is the first word that is not a
# flag or a flag's value. Flags that take a value: -A -b -F -t -R and their long forms.
set -f
set -- ${merge#merge}
set +f
pr= repo= skip=
for a in "$@"; do
  if [ -n "$skip" ]; then [ "$skip" = repo ] && repo=$a; skip=; continue; fi
  case $a in
    -R|--repo) skip=repo ;;
    --repo=*) repo=${a#--repo=} ;;
    -A|--author-email|-b|--body|-F|--body-file|-t|--subject|--match-head-commit) skip=1 ;;
    -*|*'>'*|'<'*) ;; # other flags; redirections like 2>/dev/null
    *) [ -z "$pr" ] && pr=$a ;;
  esac
done

base=
if [ -n "$pr" ]; then
  # The PR named may not be this branch's: look up its head and base branches.
  info=$(gh pr view "$pr" ${repo:+--repo "$repo"} --json headRefName,baseRefName \
    --jq '.headRefName + " " + .baseRefName' 2>/dev/null) ||
    block "could not look up PR '$pr' with gh, so it can't check that the wrap ran. Check out its branch and wrap there, or merge it yourself."
  head=${info%% *}
  base=${info#* }
  [ -n "$head" ] && [ "$head" = "$branch" ] ||
    block "PR '$pr' is for branch '${head:-unknown}', but '${branch:-a detached HEAD}' is checked out. Check out '$head' and wrap there, or merge it yourself."
fi

# Base branch: the PR's base if known, else origin's default, else main or master.
if [ -z "$base" ]; then
  base=$(git symbolic-ref -q --short refs/remotes/origin/HEAD 2>/dev/null)
  base=${base#origin/}
  [ -n "$base" ] || { git rev-parse -q --verify refs/heads/main >/dev/null && base=main; }
  [ -n "$base" ] || { git rev-parse -q --verify refs/heads/master >/dev/null && base=master; }
fi
[ -n "$branch" ] && [ "$branch" != "$base" ] ||
  block "'${branch:-a detached HEAD}' is not a feature branch off '${base:-the base branch}'. Merge from the PR's branch after its wrap."
ref=$base
git rev-parse -q --verify "refs/remotes/origin/$base" >/dev/null && ref=origin/$base
mb=$(git merge-base "$ref" HEAD 2>/dev/null) ||
  block "can't find where '$branch' left '$base'."
git diff --quiet "$mb" HEAD -- "$now" &&
  block "$now has no committed change on '$branch' since it left '$base', so the wrap hasn't run."
exit 0
