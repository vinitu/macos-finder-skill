# macOS Finder Skill

This repo stores an AI agent skill for Apple Finder.app on macOS.

The public interface is `scripts/commands`.
`scripts/applescripts` stores internal AppleScript backends and dictionary-aligned coverage.

## Installation

```bash
npx skills add vinitu/macos-finder-skill
```

Or with [skills.sh](https://skills.sh):

```bash
skills.sh add vinitu/macos-finder-skill
```

## Prerequisites

- macOS with Finder.app
- Automation permission granted to your terminal app

## Public Interface

Run skill actions with:

```bash
scripts/commands/<entity>/<action>.sh [args...]
```

## Backend Map

- `scripts/commands/application/*` → AppleScript in `scripts/applescripts/application/*`
- `scripts/commands/disk/*` → AppleScript in `scripts/applescripts/disk/*`
- `scripts/commands/file/*` → AppleScript in `scripts/applescripts/file/*`
- `scripts/commands/folder/*` → AppleScript in `scripts/applescripts/folder/*`
- `scripts/commands/item/*` → AppleScript in `scripts/applescripts/item/*`
- `scripts/commands/trash/*` → AppleScript in `scripts/applescripts/trash/*`
- `scripts/commands/volume/*` → AppleScript in `scripts/applescripts/volume/*`
- `scripts/commands/window/*` → AppleScript in `scripts/applescripts/window/*`

## Command Surface

Application:

- `scripts/commands/application/insertion-location.sh`
- `scripts/commands/application/selection.sh`

Disk:

- `scripts/commands/disk/info.sh`

File:

- `scripts/commands/file/copy.sh`
- `scripts/commands/file/delete.sh`
- `scripts/commands/file/move.sh`
- `scripts/commands/file/open.sh`
- `scripts/commands/file/rename.sh`
- `scripts/commands/file/reveal.sh`

Folder:

- `scripts/commands/folder/create.sh`
- `scripts/commands/folder/list.sh`

Item:

- `scripts/commands/item/comment.sh`
- `scripts/commands/item/info.sh`
- `scripts/commands/item/label.sh`
- `scripts/commands/item/list.sh`
- `scripts/commands/item/url.sh`

Trash:

- `scripts/commands/trash/empty.sh`

Volume:

- `scripts/commands/volume/list.sh`

Window:

- `scripts/commands/window/clean-up.sh`
- `scripts/commands/window/list.sh`
- `scripts/commands/window/new.sh`

## Validation

```bash
make compile
make test
```
