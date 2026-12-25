#!/usr/bin/env bash

read -r -p "Enter a sentence: " sentence

reversed=""
for word in $sentence; do
  reversed="$word $reversed"
done
echo "$reversed"