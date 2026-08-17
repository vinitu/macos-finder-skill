#!/usr/bin/env bash
# Output: JSON (status string).
# Requires: AppleScript backend.
# Example:
#   {"success":true,"data":"opened"}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") <path> [application_path]" >&2; }

main() {
  [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]] && { usage; exit 0; }
  [[ $# -lt 1 || $# -gt 2 ]] && { usage; json_fail "expected 1-2 arguments: <path> [application_path]"; }
  local path="$1" app="${2:-}"
  if [[ -n "$app" ]]; then
    run_backend file open "$path" "$app"
  else
    run_backend file open "$path"
  fi
}

main "$@"