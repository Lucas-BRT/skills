# Filesystems, compression, and snapshots

## Detect OS and filesystem layout (read-only)

- **Linux:** `df -hT`, `findmnt`, `lsblk -f`; check `/dev/shm` (`df -h /dev/shm`) and whether `/tmp` is `tmpfs` or disk-backed.
- **macOS:** `df -h`, `diskutil list`, `diskutil apfs list`.
- **Windows (PowerShell):** `Get-Volume`, `Get-PSDrive -PSProvider FileSystem`.

## Universal copy-on-write and compression rule

On copy-on-write, compressed, or deduplicated filesystems (`btrfs`, `ZFS`, `APFS`, compressed `NTFS`), `du` reports apparent or logical size and rarely equals reclaimed free space.

- Say "`du` shows X" rather than "freed X".
- Always re-check actual free space after a cleanup (`df -h`, `zfs list`, or `Get-Volume`).
- When space does not drop after deletion, check snapshots, clones, and open unlinked file descriptors before escalating.
- Never delete snapshots automatically; snapshots are rollback points that only the user may authorize removing.

## Filesystem-specific diagnostics

### btrfs (Linux)
- Inspect real allocation: `btrfs filesystem usage <mount>` and `btrfs subvolume list <mount>`.
- Check snapshot managers if installed: `snapper list-configs`, `snapper -c <config> list`, or `timeshift --list`.
- High-churn build directories (such as `target/`) captured by periodic snapshots inflate retained space. Propose isolating them in a non-snapshotted subvolume or separate build directory; never restructure mounts without explicit approval.

### ZFS (Linux, BSD, illumos)
- Inspect dataset and snapshot usage: `zfs list -o name,used,avail,refer,usedbysnapshots,compressratio`, `zfs list -t snapshot`, and `zpool list`.
- Deleting files in a dataset only frees blocks not referenced by any snapshot or clone (`usedbysnapshots` reveals retained space).
- Do not confuse ZFS ARC (RAM cache) with disk consumption.

### APFS (macOS)
- Inspect local snapshots: `tmutil listlocalsnapshots /` and `diskutil apfs list`.
- Local Time Machine snapshots and APFS copy-on-write clones hold deleted space until macOS reclaims purgeable space or the user explicitly removes snapshots.

### Windows (`NTFS`, `ReFS`, `WSL2`)
- Check Volume Shadow Copies (when elevated): `vssadmin list shadows`.
- Inside `WSL2`, deleting files frees space inside the Linux filesystem but does not automatically shrink the host `.vhdx` virtual disk; note that compaction requires a separate host step.

### Standard filesystems (`ext4`, `XFS`, `exFAT`, and others)
- Deleted files normally reclaim space immediately.
- If `df` still shows much higher usage than `du` on Unix, check for running processes holding deleted files open (`lsof +L1`).
