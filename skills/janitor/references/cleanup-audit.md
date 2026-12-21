# Disk cleanup audit and repository deletion checklist

Run read-only measurements first and present a structured table for approval before running any destructive command on files not created by the current task.

## Read-only inventory

Inspect candidates using the OS's native tools (`du -sh` / `find` on Unix; `Get-ChildItem` + `Measure-Object` in PowerShell):

- **Stale build artifacts:** `target/`, `node_modules/`, `.venv/`, `dist/`, `build/`, `.gradle/`, `.next/` — include measured size and last-modified time (flag projects untouched for 30+ days as candidates).
- **User and tool caches:**
  - Linux: `~/.cache`
  - macOS: `~/Library/Caches`
  - Windows: `%LOCALAPPDATA%` cache folders and `%TEMP%`
  - Language package caches (`cargo`, `uv`, `pip`, `npm`, `bun`, `go`) and local ML model weights.
- **Containers (Docker / Podman):** run `docker system df -v` (or `podman system df`). Inspect named and mounted volumes for live application data before ever suggesting `builder prune`, `image prune`, or `volume prune`.

## Pre-deletion repository checklist

Before deleting any repository directory, verify all five items and list any findings to the user:

1. **Uncommitted and untracked work:** `git status --short`
2. **Saved stashes:** `git stash list`
3. **Local-only commits:** `git log --branches --not --remotes --oneline`
4. **Branches without an upstream:** `git branch -vv`
5. **Valuable ignored files:** check for local secrets, `.env` files, databases, or generated keys ignored by `.gitignore`.

## Approval table format

Present candidates in one concise table and wait for explicit confirmation:

```markdown
| Path | Measured size | Last touched | Risk | Suggested action |
|---|---|---|---|---|
```

After user-approved cleanup finishes, re-check actual free space (`df -h`, `zfs list`, or `Get-Volume`) and report both the before/after figures and any remaining space held by snapshots or open files.
