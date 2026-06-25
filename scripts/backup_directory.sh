#!/bin/bash
# Author: Nir
# Purpose: Create a compressed .tar.gz backup archive from a directory.

set -u

usage() {
    echo "Usage: $0 SOURCE_DIRECTORY [OUTPUT_DIRECTORY]"
    echo "Example: $0 ~/Documents ./backups"
}

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    usage
    exit 1
fi

source_dir=${1%/}
output_dir=${2:-.}

if [ ! -d "$source_dir" ]; then
    echo "Error: source directory does not exist: $source_dir" >&2
    exit 1
fi

if [ ! -d "$output_dir" ]; then
    mkdir -p "$output_dir" || {
        echo "Error: could not create output directory: $output_dir" >&2
        exit 1
    }
fi

base_name=$(basename "$source_dir")
parent_dir=$(cd "$(dirname "$source_dir")" && pwd)
timestamp=$(date +"%Y%m%d_%H%M%S")
archive_path="$output_dir/${base_name}_backup_${timestamp}.tar.gz"

tar -czf "$archive_path" -C "$parent_dir" "$base_name" || {
    echo "Error: backup failed" >&2
    exit 1
}

echo "Backup created successfully."
echo "Archive: $archive_path"
du -h "$archive_path" 2>/dev/null || ls -lh "$archive_path"
