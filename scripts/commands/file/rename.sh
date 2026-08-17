#!/usr/bin/env bash
# Output: JSON (status string).
# Requires: AppleScript backend, --force (destructive: changes the item name).
# Example:
#   {"success":true,"data":"renamed"}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") <path> <new_name> [--force]" >&2; }

main() {
  local force=0 path="" new_name=""
  for a in "$@"; do
    case "$a" in
      --force) force=1 ;;
      -h|--help) usage; exit 0 ;;
      *)
        if [[ -z "$path" ]]; then path="$a"
        elif [[ -z "$new_name" ]]; then new_name="$a"
        else usage; json_fail "too many arguments"; fi
        ;;
    esac
  done
  [[ "$force" == "1" ]] || json_fail "rename requires --force"
  require_arg "$path" "path"
  require_arg "$new_name" "new_name"
  run_backend file rename "$path" "$new_name"
}

main "$@"