#!/usr/bin/env bash

PASS=0
FAIL=0

URL="http://127.0.0.1/inventory"

check() {
    local name="$1"
    shift

    if "$@" > /dev/null 2>&1
    then
        echo "[PASS] $name"
        ((PASS+=1))
    else
        echo "[FAIL] $name"
        ((FAIL+=1))
    fi
}

port_check() {
    ss -H -tln '( sport = :80 )' | grep -q .
}

http_check() {
    local code

    code=$(curl -sS --max-time 3 \
        -o /dev/null -w '%{http_code}' "$1") &&
        [[ "$code" == "200" ]]
}

data_check() {
    (
        set -o pipefail

        curl -fsS --max-time 3 "$URL/inventory.json" |
            python3 -c '
import json, sys
items = json.load(sys.stdin)["inventory"]
sys.exit(not (
    len(items) == 5 and
    sum(i["quantity"] for i in items) == 650
))
'
    )
}

echo "=== AZURE SERVER HEALTH CHECK ==="

check "Nginx Service" systemctl is-active nginx
check "TCP Port 80" port_check
check "HTML HTTP 200" http_check "$URL/"
check "JSON HTTP 200" http_check "$URL/inventory.json"
check "Inventory Data: 5 items / 650" data_check
check "File Integrity" cmp -s \
    "$HOME/inventory.json" \
    /var/www/html/inventory/inventory.json

echo "================================="
echo "PASS: $PASS"
echo "FAIL: $FAIL"
echo "TOTAL: $((PASS+FAIL))"

if (( FAIL == 0 ))
then
    echo "RESULT: HEALTHY"
    exit 0
else
    echo "RESULT: UNHEALTHY"
    exit 1
fi
