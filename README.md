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

- `scripts/commands/file/*` → AppleScript in `scripts/applescripts/file/*`
- `scripts/commands/folder/*` → AppleScript in `scripts/applescripts/folder/*`
- `scripts/commands/window/*` → AppleScript in `scripts/applescripts/window/*`

## Command Surface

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

Window:

- `scripts/commands/window/clean-up.sh`
- `scripts/commands/window/list.sh`
- `scripts/commands/window/new.sh`

## Validation

```bash
make compile
make test
```
