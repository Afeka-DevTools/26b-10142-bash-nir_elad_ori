#!/bin/bash
# Author: Ori
# Purpose: Remove generated temporary project files safely.

set -u

usage() {
    echo "Usage: $0 PROJECT_DIRECTORY [--execute]"
    echo "Dry-run is the default. Add --execute to remove matching files/directories."
    echo "Example: $0 . --execute"
}

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    usage
    exit 1
fi

project_dir=${1%/}
mode=${2:-}

if [ ! -d "$project_dir" ]; then
    echo "Error: project directory does not exist: $project_dir" >&2
    exit 1
fi

if [ -n "$mode" ] && [ "$mode" != "--execute" ]; then
    usage
    exit 1
fi

find "$project_dir" \
    \( -type d \( -name node_modules -o -name __pycache__ \) -print -prune \) \
    -o \( -type f \( -name '*.class' -o -name '*.pyc' -o -name '.DS_Store' -o -name '*.tmp' \) -print \) |
while IFS= read -r item; do
    if [ "$mode" = "--execute" ]; then
        echo "Removing: $item"
        rm -rf "$item"
    else
        echo "Would remove: $item"
    fi
done

if [ "$mode" = "--execute" ]; then
    echo "Cleanup completed."
else
    echo "Dry-run only. Re-run with --execute to remove matching items."
fi
