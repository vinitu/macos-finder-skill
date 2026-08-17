#!/usr/bin/env bash
# Shared helpers for Finder command wrappers.
# All public commands return JSON:
#   {"success":true,"data":<payload>}
#   {"success":false,"error":"<message>"}

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"

# Resolve jq once (required dependency).
JQ_BIN="${JQ_BIN:-}"
if [[ -z "$JQ_BIN" ]]; then
  if command -v jq >/dev/null 2>&1; then
    JQ_BIN="$(command -v jq)"
  elif [[ -x /opt/homebrew/bin/jq ]]; then
    JQ_BIN="/opt/homebrew/bin/jq"
  else
    JQ_BIN="jq"
  fi
fi

# Emit a JSON failure envelope and exit 1.
json_fail() {
  local msg="$1"
  printf '{"success":false,"error":%s}\n' "$(printf '%s' "$msg" | "$JQ_BIN" -Rs .)"
  exit 1
}

# Emit a JSON success envelope with the given JSON payload.
json_ok() {
  local payload="${1:-{}}"
  printf '{"success":true,"data":%s}\n' "$payload"
}

# Wrap a plain-text string into the success envelope as a JSON string.
json_wrap() {
  local raw="${1-}"
  printf '{"success":true,"data":%s}\n' "$(printf '%s' "$raw" | "$JQ_BIN" -Rs .)"
}

# Wrap newline-delimited names into a JSON array inside the success envelope.
json_wrap_array() {
  local raw="${1-}"
  printf '{"success":true,"data":%s}\n' \
    "$(printf '%s' "$raw" | "$JQ_BIN" -R . | "$JQ_BIN" -s 'map(select(length > 0))')"
}

# Wrap "key: value" lines into a JSON object inside the success envelope.
json_wrap_kv() {
  local raw="${1-}"
  printf '{"success":true,"data":%s}\n' \
    "$(printf '%s' "$raw" | "$JQ_BIN" -R -s '
      split("\n")
      | map(select(length > 0))
      | map(capture("^(?<k>[^:]+): ?(?<v>.*)$") | {(.k): .v})
      | add // {}
    ')"
}

# Validate that a required argument value is non-empty.
require_arg() {
  local v="${1:-}" l="$2"
  [[ -z "$v" ]] && json_fail "missing ${l}"
}

# Resolve the path to an AppleScript backend.
backend_script() {
  local e="$1" a="$2"
  printf '%s/scripts/applescripts/%s/%s.applescript' "$ROOT_DIR" "$e" "$a"
}

# run_backend <entity> <action> [args...]
# Runs the AppleScript backend and wraps stdout as JSON.
# Set RB_WRAP=array for newline-delimited lists, RB_WRAP=kv for key-value info.
# Default (scalar) wraps the entire output as a JSON string.
run_backend() {
  local e="$1" a="$2"; shift 2
  local sp; sp="$(backend_script "$e" "$a")"
  [[ -f "$sp" ]] || json_fail "backend script not found: ${sp}"
  local raw
  raw="$(osascript "$sp" "$@" 2>&1)" || json_fail "$raw"
  case "${RB_WRAP:-scalar}" in
    scalar) json_wrap "$raw" ;;
    array)  json_wrap_array "$raw" ;;
    kv)     json_wrap_kv "$raw" ;;
    *)      json_wrap "$raw" ;;
  esac
}