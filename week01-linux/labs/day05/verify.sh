
#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
METADATA="$SCRIPT_DIR/metadata/acl-template.txt"
CHECKSUMS="$SCRIPT_DIR/checksums.sha256"

LOCAL_USER="$(id -un)"
LOCAL_GROUP="$(id -gn)"

[[ "$EUID" -ne 0 ]] || {
    echo "Run as a normal user."
    exit 1
}

TARGET="${1:-}"

[[ "$TARGET" =~ ^/tmp/day05-restore\.[a-zA-Z0-9]+/server$ ]] \
    || {
        echo "Invalid restoration path."
        exit 1
    }

[[ -d "$TARGET" && ! -L "$TARGET" ]] || exit 1
[[ "$(realpath "$TARGET")" == "$TARGET" ]] || exit 1

sudo -v

cd "$TARGET"

for account in labdev labops labaudit
do
    sudo -n -u "$account" true || exit 1
done

passed=0
failed=0

check() {
    local label="$1"
    local expected="$2"
    shift 2

    local actual=0

    "$@" >/dev/null || actual=$?

    if [[ "$actual" -eq "$expected" ]]
    then
        printf 'PASS | %s | Expected=%s Actual=%s\n' \
            "$label" "$expected" "$actual"

        passed=$((passed + 1))
    else
        printf 'FAIL | %s | Expected=%s Actual=%s\n' \
            "$label" "$expected" "$actual"

        failed=$((failed + 1))
    fi
}

echo "=== DATA INTEGRITY ==="

check "Snapshot integrity" 0 \
    sudo sha256sum -c "$CHECKSUMS"

check "Original source integrity" 0 \
    sudo sha256sum -c reports/source-checksums.sha256

check "File count" 0 \
    test "$(sudo find . -type f | wc -l)" -eq 40

check "Directory count" 0 \
    test "$(sudo find . -type d | wc -l)" -eq 20

echo "=== ACL AND OWNERSHIP ==="

# Normalize ACL record order before comparison.
normalize_acl() {
    awk 'BEGIN {RS=""; ORS="\n"}
         {gsub(/\n/, "\t"); print}' | sort
}

compare_acl() (
    set -euo pipefail

    local tmp
    tmp="$(mktemp -d)"

    trap 'rm -f -- "$tmp/expected" "$tmp/actual"; rmdir "$tmp"' EXIT

    awk -v user="$LOCAL_USER" -v group="$LOCAL_GROUP" '
        $0 == "# owner: [LOCAL_USER]" {
            print "# owner: " user
            next
        }

        $0 == "# group: [LOCAL_GROUP]" {
            print "# group: " group
            next
        }

        {print}
    ' "$METADATA" |
        normalize_acl > "$tmp/expected" || exit 1

    sudo getfacl -R -P . |
        normalize_acl > "$tmp/actual" || exit 1

    diff -u "$tmp/expected" "$tmp/actual"
)

check "Complete ACL and ownership comparison" 0 compare_acl

echo "=== ROLE ACCESS MATRIX ==="

check_access() {
    local account="$1"
    local target="$2"
    local permissions="$3"
    local mode
    local i
    local expected

    for i in 0 1 2
    do
        case "$i" in
            0) mode="r" ;;
            1) mode="w" ;;
            2) mode="x" ;;
        esac

        expected=1

        if [[ "${permissions:$i:1}" == "$mode" ]]
        then
            expected=0
        fi

        check "$account $target $mode" "$expected" \
            sudo -n -u "$account" test "-$mode" "$target"
    done
}

check_access labdev config/server.conf "r--"
check_access labdev app/start.sh "rwx"
check_access labdev logs/application.log "r--"
check_access labdev data/inventory.csv "r--"

check_access labops config/server.conf "rw-"
check_access labops app/start.sh "r-x"
check_access labops logs/application.log "r--"
check_access labops data/inventory.csv "rw-"

check_access labaudit config/server.conf "---"
check_access labaudit app/start.sh "---"
check_access labaudit logs/application.log "r--"
check_access labaudit data/inventory.csv "---"

echo "=== INCIDENT RECOVERY TESTS ==="

check "INC-002 Application execution" 0 \
    sudo -n -u labdev ./incidents/execution/start.sh

check "INC-003 Operator read" 0 \
    sudo -n -u labops test -r incidents/ownership/server.conf

check "INC-003 Operator write" 0 \
    sudo -n -u labops test -w incidents/ownership/server.conf

check "INC-004 Developer ACL read" 0 \
    sudo -n -u labdev test -r incidents/acl/server.conf

check "INC-004 Developer write restriction" 1 \
    sudo -n -u labdev test -w incidents/acl/server.conf

check "INC-005 Operator path access" 0 \
    sudo -n -u labops cat incidents/path/server.conf

check "INC-005 Directory listing restriction" 2 \
    sudo -n -u labops ls incidents/path

check "INC-005 Auditor access restriction" 1 \
    sudo -n -u labaudit cat incidents/path/server.conf

check "INC-006 SetGID directory" 0 \
    test "$(stat -c '%a' incidents/shared)" = 2770

check "INC-006 Group inheritance" 0 \
    test "$(sudo stat -c '%G' incidents/shared/after.txt)" = labshared

echo "=== SPECIAL PERMISSIONS ==="

check "Shared directory SetGID" 0 \
    test "$(stat -c '%a' special/shared)" = 2770

check "Developer inherited group" 0 \
    test "$(sudo stat -c '%G' special/shared/dev-after.txt)" = labshared

check "Operator inherited group" 0 \
    test "$(sudo stat -c '%G' special/shared/ops-after.txt)" = labshared

check "Sticky Bit directory" 0 \
    test "$(stat -c '%a' special/dropbox)" = 1770

check "Backup protection" 2 \
    sudo -n -u labops ls backup

echo
echo "Total Tests: $((passed + failed))"
echo "Total Passed: $passed"
echo "Total Failed: $failed"

if [[ "$passed" -eq 56 && "$failed" -eq 0 ]]
then
    echo "VERIFICATION PASSED"
    exit 0
else
    echo "VERIFICATION FAILED"
    exit 1
fi
