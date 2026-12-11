#!/usr/bin/env bash
set -euo pipefail
# This script deploys a selected Git branch or release tag.
# It backs up the existing website before publishing new files.

REF="${1:-main}"
REPO_DIR="$HOME/aws-website-automation"
WEB_ROOT="/var/www/html"
STAMP="$(date +%Y%m%d-%H%M%S)"


git fetch origin --prune --tags

if git show-ref --verify --quiet "refs/remotes/origin/$REF"; then

    echo "Deploying remote branch: $REF"

    git checkout -B "$REF" "origin/$REF"

elif git show-ref --verify --quiet "refs/tags/$REF"; then

    echo "Deploying release tag: $REF"

    git checkout --detach "refs/tags/$REF"

else

    echo "ERROR: Branch or tag '$REF' not found." >&2
    exit 1

fi

BACKUP_DIR="$HOME/backups"
mkdir -p "$BACKUP_DIR"

if [[ -d "$WEB_ROOT" ]]; then
    echo "Creating website backup..."

    sudo cp -a "$WEB_ROOT" "$BACKUP_DIR/website-$STAMP"

    echo "Backup completed successfully."
fi

sudo cp -a "$REPO_DIR/site/." "$WEB_ROOT/"

echo "Website files copied successfully."

echo "Restarting Apache..."

sudo systemctl restart apache2

echo "Apache restarted successfully."

echo "Deployed commit:"

git rev-parse --short HEAD

