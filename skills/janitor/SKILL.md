---
name: janitor
description: Use when auditing disk space, cleaning build artifacts, caches, container resources, or old repositories, or when running tasks that create large temporary files. Works across operating systems and filesystems to protect disk wear, snapshots, and unpushed work.
---

# Janitor

Protect storage wear, filesystem snapshots, and unpushed work whenever creating temporary outputs or reclaiming disk space. Load reference files only when the task enters their scope:

- Copy-on-write filesystems, compression, or snapshots (`btrfs`, `ZFS`, `APFS`, `NTFS`/VSS, `WSL2`, unlinked open files): read [references/filesystems-and-snapshots.md](references/filesystems-and-snapshots.md).
- Full disk audit, cache or container cleanup, or deleting repositories: read [references/cleanup-audit.md](references/cleanup-audit.md).

## Inspect the environment first

Never assume a single operating system or filesystem layout. Check the OS, mount points, filesystem type, available temp space, and snapshot tools before acting or claiming how much space was freed.

## Temporary files you create

- Place throwaway outputs (renders, benchmark dumps, scratch scripts, ad-hoc virtualenvs, temporary downloads) in the session scratch directory or the OS temp directory, never inside a repository tree. Delete them when the task ends.
- Use RAM-backed temp storage (such as `/dev/shm` on Linux) for small, short-lived, write-heavy files only after verifying it is memory-backed and has headroom.
- Write each experiment's outputs into one directory, and record its results in documentation or memory before deleting the outputs.
- Skip regenerating outputs when inputs have not changed. Cap verbose logs (`| head`, `| tail`, or equivalent) instead of writing large log files to disk.
- At task end, report any remaining temporary files and their sizes.

## Build and container hygiene

- Prefer targeted checks and cleanups (such as single-package clean) over full rebuilds that rewrite gigabytes.
- Keep container builds cache-friendly; avoid `--no-cache` unless a stale layer is proven.
- Remove abandoned model or dataset downloads once an experiment ends.

## Deletion safety gates

- Measure sizes first and report apparent size (`du` or equivalent), never claiming "freed X" without re-checking free space.
- Delete without asking only temporary files created during the current task.
- Require explicit user confirmation (with measured sizes) before deleting any other project artifacts, user caches, model weights, container resources, or repositories.
- Never delete filesystem snapshots without explicit user approval.
