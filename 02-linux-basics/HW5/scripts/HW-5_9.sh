#!/usr/bin/env bash

file=${1:-}

if [[ -z "$file" ]]; then
  echo "Error: Please provide a file path." >&2
  exit 1
fi

if [[ -f "$file" && -r "$file" ]]; then
  if ! cat -- "$file"; then
    echo "Error: Could not read '$file'." >&2
    exit 1
  fi
else
  echo "Error: File '$file' does not exist or is not readable." >&2
  exit 1
fi