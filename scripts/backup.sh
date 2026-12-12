#!/usr/bin/env bash
set -euo pipefail

# This script compresses the website and uploads it to Amazon S3.
# After a successful upload, it deletes the local archive.

BUCKET_NAME="${1:-}"

if [[ -z "$BUCKET_NAME" ]]; then
    echo "Usage: $0 <bucket-name>" >&2
    exit 1
fi

WEB_ROOT="/var/www/html"
STAMP="$(date +%Y%m%d-%H%M%S)"
ARCHIVE="site-backup-${STAMP}.tar.gz"

if [[ ! -d "$WEB_ROOT" ]]; then
    echo "ERROR: Website directory $WEB_ROOT does not exist." >&2
    exit 1
fi

create_backup() {
    echo "Creating website backup..."

    sudo tar -czf "$ARCHIVE" -C "$WEB_ROOT" .

    echo "Backup archive created: $ARCHIVE"
}

upload_backup() {
    echo "Uploading backup to S3..."

   aws s3 cp "$ARCHIVE" "s3://${BUCKET_NAME}/${ARCHIVE}"
    echo "Verifying backup in S3..."

    OBJECT_LIST=$(aws s3 ls "s3://${BUCKET_NAME}/${ARCHIVE}")

    if [[ "$OBJECT_LIST" == *"$ARCHIVE"* ]]; then
        echo "S3 backup verified successfully."
    else
        echo "ERROR: S3 backup verification failed." >&2
        return 1
    fi
}
create_backup
upload_backup

echo "Removing local archive..."
rm -f "$ARCHIVE"

echo "Backup process completed!"