#!/usr/bin/env bash

fruits=("apple" "banana" "orange" "peach")

for fruit in "${fruits[@]}"; do
    printf '%s\n' "$fruit"
done