#!/usr/bin/env bash
# Output: JSON (POSIX path string).
# Requires: AppleScript backend.
# Example:
#   {"success":true,"data":"/Users/me/Desktop/"}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0")" >&2; }

main() {
  [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]] && { usage; exit 0; }
  [[ $# -gt 0 ]] && { usage; json_fail "no arguments expected"; }
  run_backend application insertion-location
}

main "$@"