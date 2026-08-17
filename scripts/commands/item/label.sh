#!/usr/bin/env bash
# Output: JSON (label index string when reading, status string when setting).
# Requires: AppleScript backend.
# Label index: 0=none, 1-7 are colors.
# Example (get):
#   {"success":true,"data":"0"}
# Example (set):
#   {"success":true,"data":"set"}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") <path> [0|1|2|3|4|5|6|7]" >&2; }

main() {
  [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]] && { usage; exit 0; }
  [[ $# -lt 1 || $# -gt 2 ]] && { usage; json_fail "expected 1-2 arguments: <path> [label_index]"; }
  local path="$1" label="${2:-}"
  if [[ -n "$label" ]]; then
    run_backend item label "$path" "$label"
  else
    run_backend item label "$path"
  fi
}

main "$@"