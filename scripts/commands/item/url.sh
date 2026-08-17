#!/usr/bin/env bash
# Output: JSON (file URL string).
# Requires: AppleScript backend.
# Example:
#   {"success":true,"data":"file:///Users/me/Desktop/report.txt"}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") <path>" >&2; }

main() {
  [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]] && { usage; exit 0; }
  [[ $# -ne 1 ]] && { usage; json_fail "expected exactly one <path>"; }
  local path="$1"
  run_backend item url "$path"
}

main "$@"