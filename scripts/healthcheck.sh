#!/usr/bin/env bash
set -euo pipefail

# This script checks whether the website is responding.
# It records the HTTP status and attempts one Apache restart if necessary.

URL="${1:-http://localhost}"
LOG_DIR="$HOME/logs"

mkdir -p "$LOG_DIR"

STATUS="$(curl --connect-timeout 5 --max-time 10 -s -o /dev/null -w '%{http_code}' "$URL" || true)"

echo "$(date '+%F %T') $URL status=$STATUS" >> "$LOG_DIR/site-health.log"

if [[ "$STATUS" == "200" ]]; then
    echo "OK: Website is responding."
    exit 0
else
    echo "FAILED: Website returned status $STATUS."
    echo "Attempting Apache restart..."

    if ! sudo systemctl restart apache2; then
        echo "ERROR: Apache restart failed." >&2
    else
        echo "Apache restart attempted successfully."
    fi

    exit 1
fi
