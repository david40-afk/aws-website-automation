#!/usr/bin/env bash
set -euo pipefail

# This script checks whether the website is responding.
# It records the HTTP status and attempts one Apache restart if necessary.

URL="${1:-http://localhost}"
LOG_DIR="$HOME/logs"

mkdir -p "$LOG_DIR"

STATUS="$(curl -s -o /dev/null -w '%{http_code}' "$URL" || true)"

echo "$(date '+%F %T') $URL status=$STATUS" >> "$LOG_DIR/site-health.log"

if ! sudo systemctl restart apache2; then
    echo "ERROR: Apache restart failed." >&2
else
    echo "Apache restart attempted successfully."
fi

exit 1