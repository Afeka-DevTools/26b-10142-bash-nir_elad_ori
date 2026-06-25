#!/bin/bash
# Author: Nir
# Purpose: Count lines, words, and characters for files.

set -u

usage() {
    echo "Usage: $0 FILE_OR_DIRECTORY [MORE_FILES...]"
    echo "Example: $0 README.md scripts/backup_directory.sh"
}

trim_number() {
    tr -d '[:space:]'
}

print_stats() {
    file_path=$1

    if [ ! -f "$file_path" ]; then
        echo "Skip non-file path: $file_path" >&2
        return
    fi

    lines=$(wc -l < "$file_path" | trim_number)
    words=$(wc -w < "$file_path" | trim_number)
    chars=$(wc -m < "$file_path" | trim_number)
    printf '%8s %8s %8s  %s\n' "$lines" "$words" "$chars" "$file_path"
}

if [ "$#" -lt 1 ]; then
    usage
    exit 1
fi

printf '%8s %8s %8s  %s\n' "Lines" "Words" "Chars" "File"
printf '%8s %8s %8s  %s\n' "-----" "-----" "-----" "----"

for item in "$@"; do
    if [ -d "$item" ]; then
        for file_path in "$item"/*; do
            [ -e "$file_path" ] || continue
            print_stats "$file_path"
        done
    else
        print_stats "$item"
    fi
done
