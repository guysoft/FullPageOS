#!/bin/bash
set -e

export E2E_SSH_HOST="${1:-localhost}"
export E2E_SSH_PORT="${2:-2222}"
source /test/scripts/ssh-helpers.sh

echo "Test: generic font families and ASCII digits do not match an emoji font"

result=0
# Noto Color Emoji contains ASCII digits as bases for keycap sequences.
# Checking letters alone misses the spacing regression in Chromium's UI.
for pattern in sans-serif serif monospace sans-serif:charset=30; do
    if ! family=$(ssh_cmd "fc-match -f '%{family}' '$pattern'") ||
        [[ -z "$family" || "${family,,}" == *emoji* ]]; then
        echo "  FAIL: $pattern -> ${family:-no match}"
        result=1
    else
        echo "  OK: $pattern -> $family"
    fi
done

exit "$result"
