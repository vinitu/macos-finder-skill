#!/usr/bin/env bash
# Output: JSON (array of POSIX path strings).
# Requires: AppleScript backend.
# Example:
#   {"success":true,"data":["/Users/me/Desktop/file.txt"]}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0")" >&2; }

main() {
  [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]] && { usage; exit 0; }
  [[ $# -gt 0 ]] && { usage; json_fail "no arguments expected"; }
  RB_WRAP=array run_backend application selection
}

main "$@"