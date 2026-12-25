#!/usr/bin/env bash

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <filename>" >&2
  exit 1
fi

if [[ ! -f "$1" ]]; then
  echo "Error: file '$1' not found. Check the filename and try again." >&2
  exit 1
fi

echo "Number of lines in $1: $(wc -l < "$1")"