#!/usr/bin/env bash
# Output: JSON (status string).
# Requires: AppleScript backend, --force (destructive: moves item to Trash).
# Example:
#   {"success":true,"data":"deleted"}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") <path> [--force]" >&2; }

main() {
  local force=0 path=""
  for a in "$@"; do
    case "$a" in
      --force) force=1 ;;
      -h|--help) usage; exit 0 ;;
      *)
        if [[ -z "$path" ]]; then path="$a"
        else usage; json_fail "too many arguments"; fi
        ;;
    esac
  done
  [[ "$force" == "1" ]] || json_fail "delete requires --force"
  require_arg "$path" "path"
  run_backend file delete "$path"
}

main "$@"