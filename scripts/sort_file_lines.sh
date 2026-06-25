#!/bin/bash
# Author: Ori
# Purpose: Sort lines in a file alphabetically.

set -u

usage() {
    echo "Usage: $0 INPUT_FILE [OUTPUT_FILE]"
    echo "Example: $0 README.md README.sorted.txt"
}

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    usage
    exit 1
fi

input_file=$1
output_file=${2:-"$input_file.sorted"}

if [ ! -f "$input_file" ]; then
    echo "Error: input file does not exist: $input_file" >&2
    exit 1
fi

if [ "$input_file" = "$output_file" ]; then
    echo "Error: output file must be different from input file" >&2
    exit 1
fi

sort "$input_file" > "$output_file" || {
    echo "Error: sorting failed" >&2
    exit 1
}

echo "Sorted file written to: $output_file"
