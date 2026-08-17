#!/usr/bin/env bash
# Output: JSON (array of item names).
# Requires: AppleScript backend.
# Example:
#   {"success":true,"data":["report.txt","Photos"]}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") <path> [files|folders|all]" >&2; }

main() {
  [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]] && { usage; exit 0; }
  [[ $# -lt 1 || $# -gt 2 ]] && { usage; json_fail "expected 1-2 arguments: <path> [files|folders|all]"; }
  local path="$1" filter="${2:-}"
  if [[ -n "$filter" ]]; then
    RB_WRAP=array run_backend item list "$path" "$filter"
  else
    RB_WRAP=array run_backend item list "$path"
  fi
}

main "$@"