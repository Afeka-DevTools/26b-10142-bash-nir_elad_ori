#!/bin/bash
# Author: Nir
# Purpose: Add a prefix to every .txt file in a directory.

set -u

usage() {
    echo "Usage: $0 DIRECTORY PREFIX [--execute]"
    echo "Dry-run is the default. Add --execute to rename files."
    echo "Example: $0 ~/Documents/txt-files HW1_ --execute"
}

if [ "$#" -lt 2 ] || [ "$#" -gt 3 ]; then
    usage
    exit 1
fi

target_dir=${1%/}
prefix=$2
mode=${3:-}

if [ ! -d "$target_dir" ]; then
    echo "Error: directory does not exist: $target_dir" >&2
    exit 1
fi

if [ -z "$prefix" ]; then
    echo "Error: prefix cannot be empty" >&2
    exit 1
fi

if [ -n "$mode" ] && [ "$mode" != "--execute" ]; then
    usage
    exit 1
fi

found=0
renamed=0

for file_path in "$target_dir"/*.txt; do
    [ -e "$file_path" ] || continue
    found=$((found + 1))
    file_name=$(basename "$file_path")

    case "$file_name" in
        "$prefix"*)
            echo "Skip already-prefixed file: $file_name"
            continue
            ;;
    esac

    new_path="$target_dir/$prefix$file_name"
    echo "Rename: $file_path -> $new_path"

    if [ "$mode" = "--execute" ]; then
        if [ -e "$new_path" ]; then
            echo "Error: target already exists, skipping: $new_path" >&2
            continue
        fi
        mv "$file_path" "$new_path" || exit 1
        renamed=$((renamed + 1))
    fi
done

if [ "$found" -eq 0 ]; then
    echo "No .txt files found in $target_dir"
elif [ "$mode" = "--execute" ]; then
    echo "Files renamed: $renamed"
else
    echo "Dry-run only. Re-run with --execute to apply changes."
fi
