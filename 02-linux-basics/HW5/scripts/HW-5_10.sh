#!/usr/bin/env bash
set -euo pipefail

watch_dir="$HOME/watch"
mkdir -p "$watch_dir"

while true; do
  while IFS= read -r -d '' file; do
    [[ -f "$file" && "$file" != *.back ]] || continue
    cat -- "$file"
    mv -- "$file" "$file.back"
  done < <(find "$watch_dir" -maxdepth 1 -type f ! -name '*.back' -print0)
  sleep 1
done