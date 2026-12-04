# Shared helpers for the AIProjectSetup hooks (ADR 0020). POSIX sh: no bash-only syntax.
# Sourced by each hook script. Uses only sh, cat, sed, grep, date, mkdir, mv, rm, git.
# Input JSON may be one line or pretty-printed: each field is read from the line it is on.

# Read the hook's JSON input once. Fields are read from this text with sed (no jq).
aips_read_input() {
  AIPS_INPUT=$(cat)
}

# aips_json_str NAME [TEXT]: a flat string field, still JSON-escaped (so it can be written
# back into JSON as-is). Empty if absent. TEXT defaults to the hook input.
aips_json_str() {
  printf '%s\n' "${2-$AIPS_INPUT}" |
    sed -nE 's/.*"'"$1"'"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | sed -n '1p'
}

# aips_json_num NAME [TEXT]: a flat integer field. Empty if absent.
aips_json_num() {
  printf '%s\n' "${2-$AIPS_INPUT}" |
    sed -nE 's/.*"'"$1"'"[[:space:]]*:[[:space:]]*(-?[0-9]+).*/\1/p' | sed -n '1p'
}

# aips_json_unescape TEXT: undo \\ and \" for display (paths). Other escapes are left as-is.
aips_json_unescape() {
  printf '%s' "$1" | sed 's/\\\\/\\/g; s/\\"/"/g'
}

# aips_json_escape TEXT: escape a value for writing inside a JSON string.
aips_json_escape() {
  printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'
}

# aips_config SECTION KEY DEFAULT: read `SECTION:` / `  KEY: value` from .setup/config.yml.
# Plain two-level block YAML only; anything else (flow style, missing file) gives DEFAULT.
aips_config() {
  _v=
  if [ -f .setup/config.yml ]; then
    _v=$(sed -n "/^$1:[[:space:]]*\(#.*\)\{0,1\}\$/,/^[^[:space:]#]/p" .setup/config.yml |
      sed -n "s/^[[:space:]][[:space:]]*$2:[[:space:]]*//p" | sed -n '1p' |
      sed 's/[[:space:]]#.*//; s/[[:space:]]*$//; s/^"\(.*\)"$/\1/; s/^'"'"'\(.*\)'"'"'$/\1/')
  fi
  if [ -n "$_v" ]; then printf '%s' "$_v"; else printf '%s' "$3"; fi
}

# aips_epoch_day YYYY-MM-DD: days since 1970-01-01 for a calendar date (no `date -d`, which
# BSD date lacks). Empty if TEXT isn't a date in that form. Civil-from-days algorithm by
# Howard Hinnant, for years from 0.
aips_epoch_day() {
  case $1 in [0-9][0-9][0-9][0-9]-[01][0-9]-[0-3][0-9]) ;; *) return 0 ;; esac
  _y=${1%%-*}; _m=${1#*-}; _m=${_m%-*}; _d=${1##*-}
  _y=${_y#0}; _y=${_y#0}; _y=${_y#0}; _m=${_m#0}; _d=${_d#0} # no leading 0: sh reads it as octal
  [ "$_m" -le 2 ] && _y=$((_y - 1))
  if [ "$_m" -gt 2 ]; then _m=$((_m - 3)); else _m=$((_m + 9)); fi
  _e=$((_y / 400)); _yoe=$((_y - _e * 400))
  _doy=$(( (153 * _m + 2) / 5 + _d - 1 ))
  printf '%s' $(( _e * 146097 + _yoe * 365 + _yoe / 4 - _yoe / 100 + _doy - 719468 ))
}

# aips_start: go to the project and exit 0 silently unless it is set up and hooks are on.
aips_start() {
  if [ -n "${CLAUDE_PROJECT_DIR-}" ]; then
    cd "$CLAUDE_PROJECT_DIR" 2>/dev/null || exit 0
  fi
  [ -d .setup ] || exit 0
  case $(aips_config hooks enabled true) in
    false|False|FALSE|no|off) exit 0 ;;
  esac
}

# aips_now_path: paths.now with its default.
aips_now_path() {
  aips_config paths now docs/now.md
}
