#!/bin/bash
# Author: Elad
# Purpose: Display a compact uptime report.

set -u

usage() {
    echo "Usage: $0"
}

if [ "$#" -ne 0 ]; then
    usage
    exit 1
fi

echo "Uptime report"
echo "-------------"
echo "Date: $(date)"
echo "Host: $(hostname)"
echo "User sessions: $(who | wc -l | tr -d '[:space:]')"
echo "Raw uptime: $(uptime)"

if [ -r /proc/uptime ]; then
    seconds=$(awk '{print int($1)}' /proc/uptime)
    days=$((seconds / 86400))
    hours=$(((seconds % 86400) / 3600))
    minutes=$(((seconds % 3600) / 60))
    echo "Parsed uptime: ${days}d ${hours}h ${minutes}m"
fi

