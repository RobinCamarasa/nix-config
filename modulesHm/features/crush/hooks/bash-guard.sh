#!/usr/bin/env bash
set -euo pipefail

blocked=(cat head tail less more awk grep egrep fgrep rg ag find)

while read -r word; do
  for b in "${blocked[@]}"; do
    if [[ "$word" == "$b" ]]; then
      echo "Use view, grep, glob, or ls instead of $b." >&2
      exit 2
    fi
  done
done < <(printf '%s\n' "$CRUSH_TOOL_INPUT_COMMAND" | tr ';&|()' '\n\n\n\n\n' | sed 's/^[[:space:]]*//;s/[[:space:]].*//')

echo '{}'
