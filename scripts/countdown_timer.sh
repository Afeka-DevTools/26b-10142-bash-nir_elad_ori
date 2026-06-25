#!/bin/bash
# Author: Elad
# Purpose: Count down from a time value in HH:MM:SS format.

set -u

usage() {
    echo "Usage: $0 HH:MM:SS [--no-sleep]"
    echo "Example: $0 00:00:10"
}

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    usage
    exit 1
fi

time_value=$1
mode=${2:-}

if [ -n "$mode" ] && [ "$mode" != "--no-sleep" ]; then
    usage
    exit 1
fi

case "$time_value" in
    [0-9][0-9]:[0-9][0-9]:[0-9][0-9])
        ;;
    *)
        echo "Error: time must be in HH:MM:SS format" >&2
        exit 1
        ;;
esac

hours=${time_value%%:*}
rest=${time_value#*:}
minutes=${rest%%:*}
seconds=${rest##*:}

total_seconds=$((10#$hours * 3600 + 10#$minutes * 60 + 10#$seconds))

while [ "$total_seconds" -ge 0 ]; do
    h=$((total_seconds / 3600))
    m=$(((total_seconds % 3600) / 60))
    s=$((total_seconds % 60))
    printf 'Remaining: %02d:%02d:%02d\n' "$h" "$m" "$s"

    if [ "$total_seconds" -eq 0 ]; then
        break
    fi

    if [ "$mode" != "--no-sleep" ]; then
        sleep 1
    fi

    total_seconds=$((total_seconds - 1))
done

echo "Done."

