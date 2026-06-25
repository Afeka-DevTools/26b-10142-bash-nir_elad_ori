#!/bin/bash
# Author: Ori
# Purpose: Check path permissions for files and directories.

set -u

usage() {
    echo "Usage: $0 PATH [MORE_PATHS...]"
    echo "   or: $0 --file PATH_LIST_FILE"
    echo "Example: $0 README.md scripts"
}

path_type() {
    if [ -L "$1" ]; then
        echo "symlink"
    elif [ -d "$1" ]; then
        echo "directory"
    elif [ -f "$1" ]; then
        echo "file"
    else
        echo "other"
    fi
}

check_path() {
    item=$1

    if [ ! -e "$item" ] && [ ! -L "$item" ]; then
        printf '%-40s %-10s %-5s %-5s %-5s\n' "$item" "missing" "no" "no" "no"
        return
    fi

    readable=no
    writable=no
    executable=no

    [ -r "$item" ] && readable=yes
    [ -w "$item" ] && writable=yes
    [ -x "$item" ] && executable=yes

    printf '%-40s %-10s %-5s %-5s %-5s\n' "$item" "$(path_type "$item")" "$readable" "$writable" "$executable"
}

if [ "$#" -lt 1 ]; then
    usage
    exit 1
fi

printf '%-40s %-10s %-5s %-5s %-5s\n' "Path" "Type" "Read" "Write" "Exec"
printf '%-40s %-10s %-5s %-5s %-5s\n' "----" "----" "----" "-----" "----"

if [ "$1" = "--file" ]; then
    if [ "$#" -ne 2 ]; then
        usage
        exit 1
    fi

    list_file=$2
    if [ ! -f "$list_file" ]; then
        echo "Error: list file does not exist: $list_file" >&2
        exit 1
    fi

    while IFS= read -r item; do
        [ -n "$item" ] || continue
        check_path "$item"
    done < "$list_file"
else
    for item in "$@"; do
        check_path "$item"
    done
fi

