#!/bin/bash
# Author: Ori
# Purpose: Print the most frequent words in a text file.

set -u

usage() {
    echo "Usage: $0 TEXT_FILE [TOP_N]"
    echo "Example: $0 README.md 10"
}

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    usage
    exit 1
fi

text_file=$1
top_n=${2:-20}

if [ ! -f "$text_file" ]; then
    echo "Error: text file does not exist: $text_file" >&2
    exit 1
fi

case "$top_n" in
    ''|*[!0-9]*)
        echo "Error: TOP_N must be a positive integer" >&2
        exit 1
        ;;
esac

if [ "$top_n" -eq 0 ]; then
    echo "Error: TOP_N must be greater than zero" >&2
    exit 1
fi

echo "Top $top_n words in $text_file"
LC_ALL=C tr '[:upper:]' '[:lower:]' < "$text_file" \
    | LC_ALL=C tr -cs '[:alnum:]' '\n' \
    | grep -v '^$' \
    | sort \
    | uniq -c \
    | sort -nr \
    | head -n "$top_n"
