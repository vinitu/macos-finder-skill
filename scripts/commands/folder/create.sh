#!/usr/bin/env bash
# Output: JSON (status string).
# Requires: AppleScript backend.
# Example:
#   {"success":true,"data":"created"}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") <parent_path> <folder_name>" >&2; }

main() {
  [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]] && { usage; exit 0; }
  [[ $# -ne 2 ]] && { usage; json_fail "expected exactly two arguments: <parent_path> <folder_name>"; }
  local parent="$1" name="$2"
  run_backend folder create "$parent" "$name"
}

main "$@"