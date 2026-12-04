
#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$SCRIPT_DIR/sample-data/server"
METADATA="$SCRIPT_DIR/metadata/acl-template.txt"
CHECKSUMS="$SCRIPT_DIR/checksums.sha256"

LOCAL_USER="$(id -un)"
LOCAL_GROUP="$(id -gn)"

fail() {
    echo "ERROR: $*" >&2
    exit 1
}

# Require a normal user, not a root shell.
[[ "$EUID" -ne 0 ]] || fail "Run as a normal user."

# Require a dedicated temporary restoration path.
[[ $# -eq 1 ]] || fail "Usage: bash setup.sh TARGET"

TARGET="$1"

[[ "$TARGET" =~ ^/tmp/day05-restore\.[a-zA-Z0-9]+/server$ ]] \
    || fail "Invalid restoration path."

PARENT="$(dirname "$TARGET")"

[[ -d "$PARENT" && ! -L "$PARENT" && -O "$PARENT" ]] \
    || fail "Invalid restoration parent directory."

[[ "$(realpath "$PARENT")" == "$PARENT" ]] \
    || fail "Unexpected parent path."

[[ ! -e "$TARGET" && ! -L "$TARGET" ]] \
    || fail "Target already exists."

# Verify required commands.
for cmd in sudo getfacl setfacl sha256sum \
           stat find awk sort diff realpath
do
    command -v "$cmd" >/dev/null \
        || fail "Missing command: $cmd"
done

echo "=== ACCOUNT PRECHECK ==="

# Existing lab users are required.
for account in labdev labops labaudit
do
    id "$account" || fail "Missing user: $account"
done

for group in labdevelopers laboperators \
             labauditors labshared
do
    getent group "$group" >/dev/null \
        || fail "Missing group: $group"
done

[[ "$(id -gn labdev)" == labdevelopers ]] \
    || fail "Invalid developer primary group."

[[ "$(id -gn labops)" == laboperators ]] \
    || fail "Invalid operator primary group."

[[ "$(id -gn labaudit)" == labauditors ]] \
    || fail "Invalid auditor primary group."

for account in labdev labops labaudit
do
    id -Gn "$account" | tr ' ' '\n' | grep -qx labshared \
        || fail "Missing shared group: $account"
done

echo "=== SOURCE VALIDATION ==="

[[ -d "$SOURCE" && -f "$METADATA" && -f "$CHECKSUMS" ]] \
    || fail "Required source data is missing."

[[ -z "$(find "$SOURCE" -type l -print -quit)" ]] \
    || fail "Symbolic links are not allowed."

[[ "$(find "$SOURCE" -type f | wc -l)" -eq 40 ]] \
    || fail "Unexpected source file count."

[[ "$(grep -c '^# file:' "$METADATA")" -eq 60 ]] \
    || fail "Unexpected metadata entry count."

(
    cd "$SOURCE"
    sha256sum -c "$CHECKSUMS"
)

sudo -v

echo "=== COPY SAMPLE DATA ==="

mkdir -m 755 "$TARGET"
cp -R "$SOURCE/." "$TARGET/"

# Git does not track empty directories.
mkdir -p "$TARGET"/special/umask-demo/{dir-0022,dir-0027,dir-0077}

[[ "$(find "$TARGET" -type f | wc -l)" -eq 40 ]] \
    || fail "Unexpected restored file count."

[[ "$(find "$TARGET" -type d | wc -l)" -eq 20 ]] \
    || fail "Unexpected restored directory count."

echo "=== VALIDATE METADATA PATHS ==="

# Normalize relative paths before comparison.
diff -u \
    <(find "$TARGET" -printf '%P\n' |
        awk 'NF {print} !NF {print "."}' |
        LC_ALL=C sort) \
    <(sed -n 's/^# file: //p' "$METADATA" |
        sed 's|^\./||' |
        LC_ALL=C sort) \
    || fail "Metadata paths do not match restored files."

echo "Metadata path validation passed."

# Reject unexpected owners or groups.
awk '
    /^# owner:/ {
        if ($3 !~ /^(\[LOCAL_USER\]|root|labdev|labops|labaudit)$/)
            exit 1
    }

    /^# group:/ {
        if ($3 !~ /^(\[LOCAL_GROUP\]|root|labdevelopers|laboperators|labauditors|labshared)$/)
            exit 1
    }
' "$METADATA" || fail "Unexpected owner or group in metadata."

echo "=== RESTORE OWNERSHIP AND ACL ==="

(
    cd "$TARGET"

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
    ' "$METADATA" | sudo setfacl --restore=-
)

echo "=== RESTORED SOURCE INTEGRITY ==="

(
    cd "$TARGET"
    sudo sha256sum -c "$CHECKSUMS"
)

echo "SETUP PASSED"
echo "Restored path: $TARGET"
