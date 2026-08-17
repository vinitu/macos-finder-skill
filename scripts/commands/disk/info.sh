#!/usr/bin/env bash
# Output: JSON (object with disk properties).
# Requires: AppleScript backend.
# Example:
#   {"success":true,"data":{"name":"Macintosh HD","capacity":"500107862016","free space":"128849018880","ejectable":"false","local volume":"true","startup":"true"}}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") <volume_name>" >&2; }

main() {
  [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]] && { usage; exit 0; }
  [[ $# -ne 1 ]] && { usage; json_fail "expected exactly one <volume_name>"; }
  local vol="$1"
  RB_WRAP=kv run_backend disk info "$vol"
}

main "$@"