#!/bin/bash
# Author: Nir
# Purpose: Check network connectivity and append a timestamped result to a log file.

set -u

usage() {
    echo "Usage: $0 [HOST] [LOG_FILE]"
    echo "Example: $0 8.8.8.8 connectivity.log"
}

if [ "$#" -gt 2 ]; then
    usage
    exit 1
fi

host=${1:-8.8.8.8}
log_file=${2:-connectivity.log}
timestamp=$(date +"%Y-%m-%d %H:%M:%S")

if ping -c 1 "$host" >/dev/null 2>&1; then
    result="ONLINE"
    message="$timestamp | $result | Host reachable: $host"
    status=0
else
    result="OFFLINE"
    message="$timestamp | $result | Host unreachable: $host"
    status=2
fi

printf '%s\n' "$message" | tee -a "$log_file"
exit "$status"

