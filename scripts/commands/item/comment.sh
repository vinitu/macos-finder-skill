#!/usr/bin/env bash
# Output: JSON (comment string when reading, status string when setting).
# Requires: AppleScript backend.
# Example (get):
#   {"success":true,"data":"Project notes"}
# Example (set):
#   {"success":true,"data":"set"}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") <path> [new_comment]" >&2; }

main() {
  [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]] && { usage; exit 0; }
  [[ $# -lt 1 || $# -gt 2 ]] && { usage; json_fail "expected 1-2 arguments: <path> [new_comment]"; }
  local path="$1" comment="${2:-}"
  if [[ -n "$comment" ]]; then
    run_backend item comment "$path" "$comment"
  else
    run_backend item comment "$path"
  fi
}

main "$@"