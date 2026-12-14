#!/usr/bin/env bash
set -euo pipefail

blocked=(cat head tail less more awk grep egrep fgrep rg ag find)
wrappers=(sudo doas env time nohup nice timeout stdbuf xargs command exec builtin watch)

deny() {
  echo "Use crush builtin tools (view, grep, glob, or ls) instead of $1." >&2
  exit 2
}

command_input="${CRUSH_TOOL_INPUT_COMMAND:-}"

segments=$(printf '%s\n' "$command_input" | sed -E 's/\$\(|`|&&|\|\||[;&|()<>]/\n/g')

while IFS= read -r segment; do
  read -ra words <<< "$segment" || true
  [[ ${#words[@]} -eq 0 ]] && continue

  idx=0
  while [[ $idx -lt ${#words[@]} ]]; do
    word="${words[$idx]}"
    name="${word##*/}"

    if [[ "$word" =~ ^[A-Za-z_][A-Za-z0-9_]*= || "$word" == -* || "$word" =~ ^[0-9.]+$ ]]; then
      idx=$((idx + 1))
      continue
    fi

    is_wrapper=0
    for w in "${wrappers[@]}"; do
      [[ "$name" == "$w" ]] && is_wrapper=1 && break
    done
    if [[ $is_wrapper -eq 1 ]]; then
      idx=$((idx + 1))
      continue
    fi

    for b in "${blocked[@]}"; do
      [[ "$name" == "$b" ]] && deny "$b"
    done

    if [[ "$name" == sed ]]; then
      for arg in "${words[@]:$((idx + 1))}"; do
        [[ "$arg" == -n || "$arg" == -*n* ]] && deny "sed -n"
      done
    fi

    break
  done
done <<< "$segments"

echo '{}'
