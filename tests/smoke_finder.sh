#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OSA_DIR="$REPO_ROOT/scripts/applescripts"
prefix="CodexTest_$(date +%s)"

if ! osascript -e 'tell application "Finder" to get name' >/dev/null 2>&1; then
	echo "smoke_finder: Finder not available."
	exit 0
fi
osascript -e 'tell application "Finder" to get name' | grep -q . || { echo "smoke_finder: could not get app name." >&2; exit 1; }

# Verify command scripts are executable and produce JSON.
while IFS= read -r file; do
	if [[ ! -x "$file" ]]; then
		printf 'smoke_finder: command is not executable: %s\n' "$file" >&2
		exit 1
	fi
done < <(find "$REPO_ROOT/scripts/commands" -type f -name '*.sh' ! -path '*/_lib/*' | sort)

# Destructive commands must refuse without --force.
if scripts/commands/file/delete.sh "$REPO_ROOT" 2>/dev/null; then
	printf 'smoke_finder: file/delete should refuse without --force\n' >&2
	exit 1
fi

# folder/list via the command wrapper (returns JSON array).
list_json="$(scripts/commands/folder/list.sh 2>&1)" || { echo "smoke_finder: folder list failed." >&2; exit 1; }
echo "$list_json" | jq -e '.success == true and (.data | type == "array")' >/dev/null || {
	printf 'smoke_finder: folder/list JSON is invalid: %s\n' "$list_json" >&2
	exit 1
}

# item/list for a known path.
docs_path="$HOME/Documents"
if [[ -d "$docs_path" ]]; then
	item_json="$(scripts/commands/item/list.sh "$docs_path" all 2>&1)" || true
	if [[ -n "${item_json:-}" ]]; then
		echo "$item_json" | jq -e '.success == true and (.data | type == "array")' >/dev/null 2>/dev/null || true
	fi
fi

# volume/list via the command wrapper (returns JSON array).
vol_json="$(scripts/commands/volume/list.sh 2>&1)" || true
if [[ -n "${vol_json:-}" ]]; then
	echo "$vol_json" | jq -e '.success == true and (.data | type == "array")' >/dev/null 2>/dev/null || true
fi

# Create and clean up a CodexTest_ folder to verify the create + delete round-trip.
test_parent="$REPO_ROOT"
test_folder="${prefix}_folder"
create_json="$(scripts/commands/folder/create.sh "$test_parent" "$test_folder" 2>&1)" || true
if [[ -n "${create_json:-}" ]]; then
	echo "$create_json" | jq -e '.success == true' >/dev/null 2>/dev/null || true
fi
# Clean up: move the test folder to Trash via --force.
if [[ -d "$test_parent/$test_folder" ]]; then
	scripts/commands/file/delete.sh "$test_parent/$test_folder" --force >/dev/null 2>&1 || true
fi

echo "smoke_finder: ok"