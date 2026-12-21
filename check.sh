#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
readonly MAX_DESC_WORDS=50
readonly MAX_SKILL_WORDS=700

errors=0

fail() {
  printf 'ERROR: %s\n' "$1" >&2
  errors=$((errors + 1))
}

# 1. Shell syntax check
bash -n "$root/install.sh" "$root/check.sh" || fail "bash syntax check failed"

# 2. Validate every skill directory under skills/
skill_count=0
for dir in "$root"/skills/*/; do
  [[ -d $dir ]] || continue
  dir=${dir%/}
  skill_count=$((skill_count + 1))
  skill_errors_before=$errors
  name=$(basename -- "$dir")
  skill_file="$dir/SKILL.md"

  if [[ ! -f $skill_file ]]; then
    fail "skills/$name: missing SKILL.md"
    continue
  fi

  # Frontmatter delimiters
  if [[ $(head -n 1 -- "$skill_file") != "---" ]]; then
    fail "skills/$name/SKILL.md: missing opening frontmatter '---'"
    continue
  fi

  closing_line=$(awk 'NR > 1 && $0 == "---" { print NR; exit }' "$skill_file")
  if [[ -z $closing_line ]]; then
    fail "skills/$name/SKILL.md: missing closing frontmatter '---'"
    continue
  fi

  frontmatter=$(sed -n "2,$((closing_line - 1))p" "$skill_file")

  fm_name=$(printf '%s\n' "$frontmatter" | awk -F': *' '$1 == "name" { sub(/^[^:]*:[[:space:]]*/, ""); gsub(/^["'\'']|["'\'']$/, ""); print; exit }')
  fm_desc=$(printf '%s\n' "$frontmatter" | awk -F': *' '$1 == "description" { sub(/^[^:]*:[[:space:]]*/, ""); gsub(/^["'\'']|["'\'']$/, ""); print; exit }')

  if [[ $fm_name != "$name" ]]; then
    fail "skills/$name/SKILL.md: frontmatter name '$fm_name' does not match directory '$name'"
  fi

  if [[ -z $fm_desc ]]; then
    fail "skills/$name/SKILL.md: missing frontmatter description"
  else
    desc_words=$(printf '%s\n' "$fm_desc" | wc -w)
    if ((desc_words > MAX_DESC_WORDS)); then
      fail "skills/$name/SKILL.md: description has $desc_words words (max $MAX_DESC_WORDS)"
    fi
  fi

  # Word budget for SKILL.md
  skill_words=$(wc -w < "$skill_file")
  if ((skill_words > MAX_SKILL_WORDS)); then
    fail "skills/$name/SKILL.md: has $skill_words words (max $MAX_SKILL_WORDS)"
  fi

  # Validate relative links from SKILL.md and references/*.md
  referenced_files=()
  while IFS= read -r rel_path; do
    [[ -n $rel_path ]] || continue
    referenced_files+=("$rel_path")
    target="$dir/$rel_path"
    if [[ ! -f $target ]]; then
      fail "skills/$name/SKILL.md: broken reference link '$rel_path'"
    elif [[ ! -s $target ]]; then
      fail "skills/$name/$rel_path: reference file is empty"
    fi
  done < <(grep -oE '\(references/[^)]+\)' "$skill_file" | sed 's/^(//; s/)$//' | sort -u || true)

  if [[ -d "$dir/references" ]]; then
    while IFS= read -r ref_md; do
      ref_dir=$(dirname -- "$ref_md")
      while IFS= read -r link; do
        [[ -n $link ]] || continue
        case "$link" in
          http://*|https://*|\#*|"../"*) continue ;;
        esac
        target="$ref_dir/$link"
        rel="${target#"$dir/"}"
        referenced_files+=("$rel")
        if [[ ! -f $target ]]; then
          fail "skills/$name/${ref_md#"$dir/"}: broken reference link '$link'"
        elif [[ ! -s $target ]]; then
          fail "skills/$name/$rel: reference file is empty"
        fi
      done < <(grep -oE '\[[^]]+\]\([^)]+\)' "$ref_md" | sed -E 's/.*\(([^)]+)\)$/\1/' | sort -u || true)
    done < <(find "$dir/references" -type f -name '*.md' | sort)
  fi

  # Check for orphan files under references/
  if [[ -d "$dir/references" ]]; then
    while IFS= read -r ref_file; do
      rel="${ref_file#"$dir/"}"
      found=0
      for r in "${referenced_files[@]+"${referenced_files[@]}"}"; do
        if [[ $r == "$rel" ]]; then
          found=1
          break
        fi
      done
      if ((found == 0)); then
        fail "skills/$name/$rel: orphan file not linked from SKILL.md or references/"
      fi
    done < <(find "$dir/references" -type f | sort)
  fi

  # Forbid external http(s) links inside skills/
  while IFS= read -r skill_asset; do
    if grep -qE 'https?://' "$skill_asset"; then
      rel_asset="${skill_asset#"$root/"}"
      fail "$rel_asset: contains external http(s) URL"
    fi
  done < <(find "$dir" -type f | sort)

  status_label="OK  "
  if ((errors > skill_errors_before)); then
    status_label="FAIL"
  fi
  printf '%s %-12s  desc=%2dw  SKILL.md=%3dw  refs=%d\n' \
    "$status_label" "$name" "${desc_words:-0}" "$skill_words" "${#referenced_files[@]}"
done

if ((skill_count == 0)); then
  fail "no skill directories found under skills/"
fi

# 3. Smoke-test install.sh --dry-run in an isolated temporary directory
tmp_dir=$(mktemp -d)
trap 'rm -rf -- "$tmp_dir"' EXIT
if ! "$root/install.sh" --dry-run "$tmp_dir" >/dev/null; then
  fail "install.sh --dry-run failed"
fi

if ((errors > 0)); then
  printf '\nFailed with %d error(s).\n' "$errors" >&2
  exit 1
fi

printf '\nAll %d skill(s) passed checks.\n' "$skill_count"
