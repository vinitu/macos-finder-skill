#!/usr/bin/env bash
# Output: JSON (status string).
# Requires: AppleScript backend, --force (destructive: empties the Trash).
# Example:
#   {"success":true,"data":"emptied"}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") [--force]" >&2; }

main() {
  local force=0
  for a in "$@"; do
    case "$a" in
      --force) force=1 ;;
      -h|--help) usage; exit 0 ;;
      *) usage; json_fail "unexpected argument: $a" ;;
    esac
  done
  [[ "$force" == "1" ]] || json_fail "empty trash requires --force"
  run_backend trash empty
}

main "$@"