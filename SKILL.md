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

- `scripts/commands/application/*`
- `scripts/commands/disk/*`
- `scripts/commands/file/*`
- `scripts/commands/folder/*`
- `scripts/commands/item/*`
- `scripts/commands/trash/*`
- `scripts/commands/volume/*`
- `scripts/commands/window/*`

## Commands

### Application

```bash
scripts/commands/application/insertion-location.sh
scripts/commands/application/selection.sh
```

### Disk

```bash
scripts/commands/disk/info.sh
```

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

### Item

```bash
scripts/commands/item/comment.sh
scripts/commands/item/info.sh
scripts/commands/item/label.sh
scripts/commands/item/list.sh
scripts/commands/item/url.sh
```

### Trash

```bash
scripts/commands/trash/empty.sh
```

### Volume

```bash
scripts/commands/volume/list.sh
```

### Window

```bash
scripts/commands/window/clean-up.sh
scripts/commands/window/list.sh
scripts/commands/window/new.sh
```

## Output Rules

- Commands return JSON by default unless noted otherwise.
- `show.sh` opens the app and returns a small JSON envelope.
- `--json`, `--plain`, and `--format=plain|json` are not supported.

## JSON Contract

Item object:

- `name` (string)

File object:

- `name` (string)
- `size` (integer, bytes)
- `kind` (string)
- `creation_date` (string, ISO 8601)
- `modification_date` (string, ISO 8601)

Folder object:

- `name` (string)

Volume object:

- `name` (string)

Scalar envelopes:

- `success/failure`: `{"success": true/false, "error": "..."}`

## Safety Boundaries

- File delete, move, and write actions must be explicit.
- Internal AppleScript files are not public API.
