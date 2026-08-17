#!/usr/bin/env bash
# Output: JSON (object with item properties).
# Requires: AppleScript backend.
# Example:
#   {"success":true,"data":{"name":"report.txt","kind":"Plain Text Document","size":"2048","creation date":"Friday, January 1, 2026 at 12:00:00 PM","modification date":"Friday, January 1, 2026 at 1:00:00 PM","displayed name":"report.txt","name extension":"txt","owner":"me","comment":""}}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") <path>" >&2; }

main() {
  [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]] && { usage; exit 0; }
  [[ $# -ne 1 ]] && { usage; json_fail "expected exactly one <path>"; }
  local path="$1"
  RB_WRAP=kv run_backend item info "$path"
}

main "$@"