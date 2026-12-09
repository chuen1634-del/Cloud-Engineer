#!/usr/bin/env bash

SERVICE="inventory-lab.service"
BASE_URL="http://127.0.0.1:8080"
APP_DIR="/opt/inventory-lab"
SOURCE="$HOME/cloud-engineer-journey/week03-linux-server/labs/day02/inventory.json"

PASS=0
FAIL=0

check() {
    local name="$1"
    shift

    if "$@" >/dev/null 2>&1; then
        echo "[PASS] $name"
        PASS=$((PASS + 1))
    else
        echo "[FAIL] $name"
        FAIL=$((FAIL + 1))
    fi
}

check_port() {
    ss -H -tln '( sport = :8080 )' \
        | grep -q '127.0.0.1:8080'
}

check_http() {
    local code

    code=$(curl -sS -o /dev/null \
        --max-time 3 \
        -w '%{http_code}' "$1") || return 1

    test "$code" = "200"
}

check_inventory() {
    (
        set -o pipefail

        curl -fsS --max-time 3 \
            "$BASE_URL/inventory.json" \
        | python3 -c '
import json
import sys

data = json.load(sys.stdin)
items = data["inventory"]

valid = (
    len(items) == 5
    and all(
        type(item["quantity"]) is int
        and item["quantity"] >= 0
        for item in items
    )
    and sum(item["quantity"] for item in items) == 650
)

sys.exit(0 if valid else 1)
'
    )
}

echo "================================"
echo "Inventory Server Health Check"
echo "================================"

check "Service running" \
    systemctl is-active --quiet "$SERVICE"

check "Journald running" \
    systemctl is-active --quiet systemd-journald

check "TCP port 8080" check_port

check "HTML HTTP 200" \
    check_http "$BASE_URL/"

check "JSON HTTP 200" \
    check_http "$BASE_URL/inventory.json"

check "Inventory file readable" \
    sudo -u labops test -r "$APP_DIR/inventory.json"

check "JSON syntax" \
    python3 -m json.tool "$APP_DIR/inventory.json"

check "Inventory data: 5 items / 650" \
    check_inventory

check "File integrity" \
    cmp -s "$SOURCE" "$APP_DIR/inventory.json"

echo "================================"
echo "PASS: $PASS"
echo "FAIL: $FAIL"
echo "TOTAL: $((PASS + FAIL))"

if [ "$FAIL" -eq 0 ]; then
    echo "RESULT: HEALTHY"
    exit 0
else
    echo "RESULT: UNHEALTHY"
    exit 1
fi

