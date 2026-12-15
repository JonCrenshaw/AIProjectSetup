#!/bin/sh
# Cited pages (ADR 0037, point 2): every upstream doc page the repo cites, each with the
# files that cite it. The citing file stands for the feature that depends on the page, so
# this list is the refresh's dependency list; nobody keeps one by hand.
# Run from the repo root, or pass the root: sh scripts/cited-pages.sh [root]
# Prints three sections and always exits 0 (a report, not a gate):
#   1. each cited page (normalized: no #anchor, no trailing slash, no .md twin suffix) and the
#      files citing it;
#   2. bare links: a Markdown line citing a page with no claim beside it, so the refresh can
#      only check that the page exists (ADR 0037, Consequences). A "Sources:" line is not
#      bare: it heads the claims under it, as in docs/verification/;
#   3. a page named without its address ("model configuration docs, 2026-12-03"), outside
#      quotes. Line by line, so a name wrapped onto the line before is caught only in a
#      script comment ("# docs, 2026-12-03"). A bare "docs checked <date>" is a date on
#      links given nearby, not a citation, and isn't reported.
# Files: tracked files (every file, if the root isn't a work tree's top), except history and the reading
# list: docs/milestones/ and CHANGELOG.md are logs, not claims to keep true;
# maintainer/sources.md is what the refresh reads anyway; tests/ holds fixtures.
root=${1:-.}
cd "$root" || exit 1

# Upstream doc hosts: the tools and standards in maintainer/sources.md's upstream group.
# Add a host here when the repo starts citing a new tool's docs.
docs='https?://(code\.claude\.com/docs|platform\.claude\.com/docs|docs\.claude\.com|docs\.anthropic\.com|docs\.github\.com|developers\.openai\.com|learn\.chatgpt\.com/docs|geminicli\.com/docs|agentskills\.io|agents\.md)'
# A URL runs to whitespace, a bracket, a quote, a backtick or a table bar. "<" stays in, so a
# placeholder (/docs/<path>) is seen whole and dropped below.
url="$docs"'[^][:space:]()>"`'"'"'*|]*'

# Git only when the root is a work tree's top: a folder inside some other repo is read whole.
list=$(if prefix=$(git rev-parse --show-prefix 2>/dev/null) && [ -z "$prefix" ]; then git ls-files
  else find . -type f ! -path './.git/*' | sed 's|^\./||'
  fi | grep -vE '^(docs/milestones/|CHANGELOG\.md$|maintainer/sources\.md$|tests/)' |
  grep -E '\.(md|sh|yml|yaml|json|txt)$')
[ -n "$list" ] || { echo "== Cited pages (0), each with the files that cite it"; exit 0; }

# grep_all ARGS: grep over every listed file, with file names (-H), one grep for speed.
grep_all() { printf '%s\n' "$list" | tr '\n' '\0' | xargs -0 grep -H "$@" 2>/dev/null; }

# Section 1. normalize: drop trailing punctuation, the #anchor, a trailing slash and the .md
# twin suffix (not a bare host like agents.md). Placeholders (<path>, …) are not pages.
grep_all -oE "$url" | sed -E 's|^([^:]*):(.*)$|\2	\1|' |
  sed -E 's/[.,;:]+	/	/; s/#[^	]*	/	/; s|/	|	|; s|^(https?://[^/	]+/[^	]*)\.md	|\1	|' |
  grep -v -e '<' -e '…' | sort -u |
  awk -F'\t' '{ n += ($1 != last) } $1 != last { out = out $1 "\n"; last = $1 } { out = out "  " $2 "\n" }
    END { printf "== Cited pages (%d), each with the files that cite it\n%s", n, out }'

# Section 2. A bare link: once the links and list or table markup are gone, fewer than three
# words are left. Markdown only; a script's "# Source:" line has its claim just above it.
echo
echo "== Bare links: a cited page with no claim on the same line"
grep_all -nE "$url" | awk -F: '$1 ~ /\.md$/ {
  f = $1; n = $2; t = $0; sub(/^[^:]*:[^:]*:/, "", t)
  if (t ~ /^[[:space:]]*(\*\*)?Sources?:/) next
  gsub(/\[[^]]*\]\([^)]*\)/, "", t); gsub(/https?:\/\/[^[:space:])]*/, "", t)
  gsub(/[-*|>#`:.,;()]/, " ", t)
  if (split(t, w, " ") < 3) print "  " f ":" n
}'

# Section 3. A named page with no URL on the line, quoted text skipped (an ADR quoting the old
# form isn't a citation).
echo
echo "== Named without an address: a page named with a date and no URL on the line"
grep_all -nE 'docs,? \(?(checked )?20[0-9]{2}-[0-9]{2}-[0-9]{2}' | grep -v '://' | awk '{
  split($0, p, ":"); loc = p[1] ":" p[2]; t = $0; sub(/^[^:]*:[^:]*:/, "", t)
  gsub(/"[^"]*"/, "", t)
  if (t ~ /[[:alnum:]-]+ docs,? \(?(checked )?20[0-9][0-9]-[0-9][0-9]-[0-9][0-9]/ && t !~ /[Tt]he docs,? \(?(checked )?20/ \
      || p[1] ~ /\.sh$/ && t ~ /^[[:space:]]*# docs,? \(?(checked )?20/) print "  " loc
}'
exit 0
