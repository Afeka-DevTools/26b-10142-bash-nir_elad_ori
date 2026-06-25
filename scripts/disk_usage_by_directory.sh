#!/bin/bash
# Author: Elad
# Purpose: Show disk usage for each immediate subdirectory.

set -u

usage() {
    echo "Usage: $0 [DIRECTORY]"
    echo "Example: $0 ~"
}

if [ "$#" -gt 1 ]; then
    usage
    exit 1
fi

target_dir=${1:-.}

if [ ! -d "$target_dir" ]; then
    echo "Error: directory does not exist: $target_dir" >&2
    exit 1
fi

echo "Disk usage by subdirectory under: $target_dir"
found=0

for item in "$target_dir"/*; do
    [ -e "$item" ] || continue
    if [ -d "$item" ]; then
        found=$((found + 1))
        du -sh "$item" 2>/dev/null
    fi
done

if [ "$found" -eq 0 ]; then
    echo "No subdirectories found."
fi
