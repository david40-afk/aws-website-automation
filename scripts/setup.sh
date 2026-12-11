#!/usr/bin/env bash
set -euo pipefail

# This script installs Apache and Git.
# It also enables and starts the Apache web server.

echo "Starting server setup..."

if ! command -v apache2 >/dev/null 2>&1; then
    echo "Installing Apache and Git..."

    sudo apt update
    sudo apt install -y apache2 git
else
    echo "Apache already installed, skipping installation."
fi

echo "Enabling Apache..."
sudo systemctl enable apache2

echo "Starting Apache..."
sudo systemctl start apache2

echo "Server setup completed successfully!"