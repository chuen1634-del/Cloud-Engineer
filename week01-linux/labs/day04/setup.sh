#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$SCRIPT_DIR/sample-data/server"
TARGET="${1:-$HOME/linux-labs/day04-log-analysis/server}"

echo "=== Day 04 Lab Setup ==="

if [[ -e "$TARGET" || -L "$TARGET" ]]; then
    echo "ERROR: Target already exists."
    echo "Existing files will not be overwritten."
    exit 1
fi

if [[ ! -d "$SOURCE" ]]; then
    echo "ERROR: Sample data directory not found."
    exit 1
fi

echo "Verifying sample data..."

(
    cd "$SOURCE"
    sha256sum -c "$SCRIPT_DIR/checksums.sha256"
)

mkdir -p "$(dirname "$TARGET")"
mkdir "$TARGET"

cp -R "$SOURCE/." "$TARGET/"

mkdir -p "$TARGET"/{backup,config,logs,data,reports}

echo "Lab setup completed."
echo "Lab directory: $TARGET"
