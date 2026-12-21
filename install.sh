#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
mode=copy
if [[ ${1:-} == --dry-run ]]; then mode=dry; shift
elif [[ ${1:-} == --check ]]; then mode=check; shift; fi
(($# == 1)) || { printf 'Usage: %s [--dry-run|--check] TARGET_DIR\n' "${0##*/}" >&2; exit 2; }
target=$1
status=0

for src in "$root"/skills/*/; do
  [[ -f $src/SKILL.md ]] || continue
  name=$(basename -- "$src")
  dst="$target/$name"
  if [[ -d $dst ]] && diff -qr -- "$src" "$dst" >/dev/null; then continue; fi
  case $mode in
    check) printf 'missing or different: %s\n' "$dst"; status=1 ;;
    dry) printf 'would install %s\n' "$dst" ;;
    copy) mkdir -p -- "$target"; rm -rf -- "$dst"; cp -a -- "${src%/}" "$dst"; printf 'installed %s\n' "$dst" ;;
  esac
done
exit "$status"
