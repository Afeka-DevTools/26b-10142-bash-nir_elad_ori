#!/bin/bash
# Author: Nir
# Purpose: Delete files older than a chosen number of days.

set -u

usage() {
    echo "Usage: $0 DIRECTORY DAYS [--execute]"
    echo "Dry-run is the default. Add --execute to delete files."
    echo "Example: $0 ~/Downloads 30 --execute"
}

if [ "$#" -lt 2 ] || [ "$#" -gt 3 ]; then
    usage
    exit 1
fi

target_dir=${1%/}
days=$2
mode=${3:-}

if [ ! -d "$target_dir" ]; then
    echo "Error: directory does not exist: $target_dir" >&2
    exit 1
fi

case "$days" in
    ''|*[!0-9]*)
        echo "Error: DAYS must be a non-negative integer" >&2
        exit 1
        ;;
esac

if [ -n "$mode" ] && [ "$mode" != "--execute" ]; then
    usage
    exit 1
fi

count=0

find "$target_dir" -type f -mtime +"$days" -print | while IFS= read -r file_path; do
    count=$((count + 1))
    if [ "$mode" = "--execute" ]; then
        echo "Deleting: $file_path"
        rm -f "$file_path"
    else
        echo "Would delete: $file_path"
    fi
done

if [ "$mode" = "--execute" ]; then
    echo "Delete command completed."
else
    echo "Dry-run only. Re-run with --execute to delete matching files."
fi
