#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${1:-$HOME/linux-labs/day04-log-analysis/server}"

echo "=== Day 04 Lab Verification ==="

if [[ ! -d "$TARGET" ]]; then
    echo "ERROR: Lab directory not found."
    exit 1
fi

cd "$TARGET"

echo "[1/4] Verifying file integrity..."
sha256sum -c "$SCRIPT_DIR/checksums.sha256"

echo "[2/4] Verifying file counts..."

FILE_COUNT="$(find . -type f | wc -l)"
REPORT_COUNT="$(find reports -type f | wc -l)"

[[ "$FILE_COUNT" -eq 24 ]]
[[ "$REPORT_COUNT" -eq 16 ]]

echo "Files: $FILE_COUNT"
echo "Reports: $REPORT_COUNT"

echo "[3/4] Verifying source logs..."

[[ "$(wc -l < logs/access.log)" -eq 20 ]]
[[ "$(wc -l < logs/error.log)" -eq 10 ]]

sha256sum -c reports/source-checksums.sha256

echo "[4/4] Verifying analysis results..."

[[ "$(wc -l < reports/api-error-rate.txt)" -eq 11 ]]
[[ "$(wc -l < reports/incident-timeline.txt)" -eq 8 ]]
[[ "$(wc -l < reports/slow-requests.log)" -eq 4 ]]

grep -Fxq "Server error rate: 20.00%" reports/analysis-summary.txt
grep -Fxq "Inventory error rate: 75.00%" reports/analysis-summary.txt

echo "All checks passed."
echo "Day 04 lab verification completed."
