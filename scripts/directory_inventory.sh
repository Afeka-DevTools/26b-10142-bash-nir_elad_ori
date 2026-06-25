#!/bin/bash
# Author: Elad
# Purpose: Count files, directories, symlinks, and total size for a directory.

set -u

usage() {
    echo "Usage: $0 [DIRECTORY]"
    echo "Example: $0 ."
}

trim_number() {
    tr -d '[:space:]'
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

files=$(find "$target_dir" -type f | wc -l | trim_number)
directories=$(find "$target_dir" -type d | wc -l | trim_number)
symlinks=$(find "$target_dir" -type l | wc -l | trim_number)
subdirectories=$((directories - 1))
size=$(du -sh "$target_dir" 2>/dev/null | awk '{print $1}')

echo "Directory inventory: $target_dir"
echo "Files: $files"
echo "Subdirectories: $subdirectories"
echo "Symlinks: $symlinks"
echo "Total size: $size"
