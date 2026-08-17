#!/usr/bin/env bash
# Output: JSON (status string).
# Requires: AppleScript backend.
# Example:
#   {"success":true,"data":"opened"}
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../_lib/common.sh"

usage() { echo "Usage: $(basename "$0") [path]" >&2; }

main() {
  [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]] && { usage; exit 0; }
  [[ $# -gt 1 ]] && { usage; json_fail "expected 0-1 arguments: [path]"; }
  local path="${1:-}"
  if [[ -n "$path" ]]; then
    run_backend window new "$path"
  else
    run_backend window new
  fi
}

main "$@"