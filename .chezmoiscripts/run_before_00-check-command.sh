#!/usr/bin/env bash

set -euo pipefail

if [ -t 2 ] && [ -z "${NO_COLOR:-}" ]; then
    YELLOW='\033[1;33m'
    RESET='\033[0m'
else
    YELLOW=''
    RESET=''
fi

check_command() {
    if ! command -v "$1" >/dev/null 2>&1; then
        printf '%b[WARN]%b %s is not installed.\n' \
            "$YELLOW" "$RESET" "$1" >&2
    fi
}

check_command fzf
check_command ghq
