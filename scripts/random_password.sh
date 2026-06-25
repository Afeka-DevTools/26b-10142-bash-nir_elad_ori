#!/bin/bash
# Author: Elad
# Purpose: Generate a random password.

set -u

usage() {
    echo "Usage: $0 [LENGTH]"
    echo "Default length: 10"
    echo "Example: $0 16"
}

if [ "$#" -gt 1 ]; then
    usage
    exit 1
fi

length=${1:-10}

case "$length" in
    ''|*[!0-9]*)
        echo "Error: length must be a positive integer" >&2
        exit 1
        ;;
esac

if [ "$length" -lt 4 ]; then
    echo "Error: length must be at least 4" >&2
    exit 1
fi

random_chars() {
    allowed=$1
    amount=$2
    LC_ALL=C tr -dc "$allowed" < /dev/urandom | head -c "$amount"
}

required="$(random_chars 'a-z' 1)"
required="$required$(random_chars 'A-Z' 1)"
required="$required$(random_chars '0-9' 1)"
required="$required$(random_chars '_@#%+=-' 1)"
remaining=$((length - 4))
password="$required$(random_chars 'A-Za-z0-9_@#%+=-' "$remaining")"

password=$(printf '%s' "$password" | fold -w 1 | awk '
    BEGIN { srand() }
    { chars[NR] = $0 }
    END {
        for (i = NR; i > 0; i--) {
            j = int(rand() * i) + 1
            printf "%s", chars[j]
            chars[j] = chars[i]
        }
    }
')

echo "$password"
