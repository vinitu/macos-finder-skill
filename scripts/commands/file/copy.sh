#!/usr/bin/env bash
# Output: JSON (status string).
# Requires: AppleScript backend, --force (destructive: may overwrite at destination).
# Example:
#   {"success":true,"data":"copied"}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") <source_path> <destination_path> [--force]" >&2; }

main() {
  local force=0 src="" dst=""
  for a in "$@"; do
    case "$a" in
      --force) force=1 ;;
      -h|--help) usage; exit 0 ;;
      *)
        if [[ -z "$src" ]]; then src="$a"
        elif [[ -z "$dst" ]]; then dst="$a"
        else usage; json_fail "too many arguments"; fi
        ;;
    esac
  done
  [[ "$force" == "1" ]] || json_fail "copy requires --force"
  require_arg "$src" "source_path"
  require_arg "$dst" "destination_path"
  run_backend file copy "$src" "$dst"
}

main "$@"