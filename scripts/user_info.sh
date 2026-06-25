#!/bin/bash
# Author: Ori
# Purpose: Show information about the current shell user.

set -u

usage() {
    echo "Usage: $0"
}

if [ "$#" -ne 0 ]; then
    usage
    exit 1
fi

current_user=$(id -un)

echo "User information"
echo "----------------"
echo "Username: $current_user"
echo "User ID: $(id -u)"
echo "Primary group ID: $(id -g)"
echo "Groups: $(id -Gn)"
echo "Home directory: ${HOME:-unknown}"
echo "Shell: ${SHELL:-unknown}"

