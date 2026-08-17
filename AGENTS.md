# Repo Guide

This repo stores a skill for macOS Finder integration on macOS.

Installed global skill directory: `~/.agents/skills/macos-finder`.
`skills check` and `skills update` may refer to this skill by upstream package name `macos-finder` from `vinitu/macos-finder-skill`.

## Public interface and internal backend

- `scripts/commands/` is the only public command surface. Run commands from the repo root with paths like `scripts/commands/<entity>/<action>.sh`.
- `scripts/applescripts/` is the internal backend. Do not call AppleScript files directly from skill instructions.
- Only commands listed in `SKILL.md` are public. Other scripts may exist for internal use or legacy cleanup.

## Goal

- Document AppleScript commands for controlling Finder accurately.
- Prefer runnable examples over long prose.
- Treat file operations as real user data — never move, delete, or modify files without explicit user approval.

## Source of truth

- `make dictionary-finder` / `make dictionary-standard`
- Live checks with `osascript`
- Raw dictionary commands live only in this file and in the `Makefile`.

## Repo Layout

- `AGENTS.md`: this file; rules for coding agents.
- `SKILL.md`: the skill contract and usage instructions for agents.
- `README.md`: public project overview and installation notes.
- `Makefile`: targets `dictionary-finder`, `check`, `compile`, `test` (test-dictionary + test-smoke).
- `scripts/applescripts/folder/list.applescript`: list item names in home Documents folder.
- `scripts/applescripts/folder/create.applescript`: create folder at path.
- `scripts/applescripts/item/list.applescript`, `scripts/applescripts/item/info.applescript`, `scripts/applescripts/item/url.applescript`, `scripts/applescripts/item/label.applescript`, `scripts/applescripts/item/comment.applescript`.
- `scripts/applescripts/file/move.applescript`, `scripts/applescripts/file/copy.applescript`, `scripts/applescripts/file/rename.applescript`, `scripts/applescripts/file/delete.applescript`, `scripts/applescripts/file/open.applescript`, `scripts/applescripts/file/reveal.applescript`.
- `scripts/applescripts/trash/empty.applescript`.
- `scripts/applescripts/window/list.applescript`, `scripts/applescripts/window/new.applescript`, `scripts/applescripts/window/clean-up.applescript`.
- `scripts/applescripts/volume/list.applescript`; `scripts/applescripts/disk/info.applescript`.
- `scripts/applescripts/application/selection.applescript`, `scripts/applescripts/application/insertion-location.applescript`.
- `tests/dictionary_contract.sh`: contract test against Finder scripting dictionary.
- `tests/smoke_finder.sh`: smoke test for script layer (skips when Finder not available).
- `.github/workflows/ci-pr.yml`: PR validation, auto-merge, version bump, tag, and release flow.
- `.github/workflows/ci-main.yml`: main-branch validation, patch tag, and release flow.

## Validation

After making changes:
- run `make check` to ensure Finder is available;
- run `make test` to run dictionary contract and smoke tests;
- run `make compile` to compile all AppleScript files (syntax check);
- update `SKILL.md` when command coverage changes.

## Pitfalls / Env limits

- Finder automation requires **Automation** permission (System Settings → Privacy & Security → Automation) for the controlling terminal.
- Accessing certain protected directories (Desktop, Documents, Downloads, iCloud Drive, external volumes) may require **Full Disk Access** for the terminal app.
- TCC (Transparency, Consent, and Control) prompts may block automation silently; document any TCC or app-state blocks clearly.
- Finder AppleScript date values use the system locale format, not ISO 8601; the shell layer passes them through as strings.

## Safety rules

- Treat all file operations as real user data. Never delete, move, copy, rename, or empty Trash without explicit user approval.
- Destructive commands (`file/delete`, `file/move`, `file/copy`, `file/rename`, `trash/empty`) require `--force`; without it they return a JSON error and exit non-zero.
- Use the `CodexTest_` prefix for any test files or folders created during development or smoke tests, and always clean them up afterwards.
- Internal AppleScript files are not public API; only `scripts/commands` is public.
- Read commands (list, info, url, selection, insertion-location, volume/list, window/list) are safe by default.

## Editing Rules

- Keep docs in simple English.
- Do not claim support for a feature unless it is verified with `osascript`.
- Treat file operations as real user data; never move, delete, or modify files without explicit user approval.
- Keep `SKILL.md` and `README.md` about the public `scripts/commands` interface, not internal backends.