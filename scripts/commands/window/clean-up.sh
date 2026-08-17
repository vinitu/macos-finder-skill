#!/usr/bin/env bash
# Output: JSON (status string).
# Requires: AppleScript backend.
# Example:
#   {"success":true,"data":"cleaned up"}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") <name|modification date|size|kind|label>" >&2; }

main() {
  [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]] && { usage; exit 0; }
  [[ $# -ne 1 ]] && { usage; json_fail "expected exactly one sort-by property"; }
  local by="$1"
  run_backend window clean-up "$by"
}

main "$@"