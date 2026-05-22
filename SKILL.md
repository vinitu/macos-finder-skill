---
name: macos-finder
description: Control Apple Finder on macOS via AppleScript. Use for file management, folder creation, opening files, revealing items, and automating Finder-based workflows.
---

# macOS Finder

Use this skill when the task is about Apple Finder.app on macOS.

## Main Rule

Use only `scripts/commands`.
Do not call `scripts/applescripts` directly.

## Requirements

- macOS with Finder.app
- Automation permissions for the terminal.

## Public Interface

Run commands from `scripts/commands`:

- `scripts/commands/file/*`
- `scripts/commands/folder/*`
- `scripts/commands/window/*`

## Commands

### File

```bash
scripts/commands/file/copy.sh
scripts/commands/file/delete.sh
scripts/commands/file/move.sh
scripts/commands/file/open.sh
scripts/commands/file/rename.sh
scripts/commands/file/reveal.sh
```

### Folder

```bash
scripts/commands/folder/create.sh
scripts/commands/folder/list.sh
```

### Window

```bash
scripts/commands/window/clean-up.sh
scripts/commands/window/list.sh
scripts/commands/window/new.sh
```

## Safety Boundaries

- File delete, move, and write actions must be explicit.
- Internal AppleScript files are not public API.
