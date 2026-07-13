# Repo Guide

This repo stores a skill for macOS Finder integration on macOS.

## Public interface and internal backend

- `scripts/commands/` is the only public command surface. Run commands from the repo root with paths like `scripts/commands/<entity>/<action>.sh`.
- `scripts/applescripts/` is the internal backend. Do not call AppleScript files directly from skill instructions.
- Only commands listed in `SKILL.md` are public. Other scripts may exist for internal use or legacy cleanup.

## Goal

- Document AppleScript commands for controlling Finder accurately.
- Prefer runnable examples over long prose.
- Treat file operations as real user data — never move, delete, or modify files without explicit user approval.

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

## Editing Rules

- Keep docs in simple English.
- Do not claim support for a feature unless it is verified with `osascript`.
- Treat file operations as real user data; never move, delete, or modify files without explicit user approval.
