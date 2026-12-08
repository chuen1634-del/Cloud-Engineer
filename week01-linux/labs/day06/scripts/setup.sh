#!/usr/bin/env bash

set -euo pipefail

export LC_ALL=C

# 스크립트 및 기준 데이터 경로 설정
BASE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

BASELINE="$BASE_DIR/baseline"

# 실패 시 생성 경로를 확인하기 위한 변수
LAB_PARENT=""
TARGET=""

# 종료 상태 및 생성 환경 안내
on_exit() {
    local rc=$?

    if (( rc != 0 ))
    then
        echo "Setup Result: FAIL"

        if [[ -n "$LAB_PARENT" ]]
        then
            echo "Incomplete Lab: $LAB_PARENT"
            echo "Inspect before removing the directory."
        fi
    fi
}

trap on_exit EXIT

echo "=== DAY06 REPRODUCIBLE LAB SETUP ==="

# root 계정으로 전체 스크립트를 실행하지 않도록 제한
if (( EUID == 0 ))
then
    echo "STOP: Run as a regular user."
    exit 1
fi

# 필수 명령어 검사
echo
echo "=== REQUIRED COMMANDS ==="

for cmd in bash awk grep sha256sum \
    getfacl setfacl diff stat sudo \
    id getent mktemp cp mkdir chmod \
    touch head
do
    if command -v "$cmd" > /dev/null 2>&1
    then
        echo "[PASS] $cmd"
    else
        echo "[FAIL] $cmd"
        exit 1
    fi
done

# 기준 데이터 존재 여부 확인
echo
echo "=== BASELINE FILE CHECK ==="

for file in \
    inventory-app.sh \
    server.conf \
    inventory.csv \
    source-checksums.sha256 \
    acl-baseline.txt \
    access-baseline.txt
do
    if [[ -f "$BASELINE/$file" ]] &&
       [[ -r "$BASELINE/$file" ]] &&
       [[ ! -L "$BASELINE/$file" ]]
    then
        echo "[PASS] $file"
    else
        echo "[FAIL] $file"
        exit 1
    fi
done

# 실습 사용자 존재 여부 확인
echo
echo "=== LAB USER CHECK ==="

for user in labdev labops labaudit
do
    if id "$user" > /dev/null 2>&1
    then
        echo "[PASS] $user"
    else
        echo "[FAIL] $user"
        exit 1
    fi
done

# 실습 그룹 존재 여부 확인
echo
echo "=== LAB GROUP CHECK ==="

for group in labdevelopers laboperators \
    labauditors labshared
do
    if getent group "$group" > /dev/null 2>&1
    then
        echo "[PASS] $group"
    else
        echo "[FAIL] $group"
        exit 1
    fi
done

# 사용자별 기본 그룹 검사
echo
echo "=== PRIMARY GROUP CHECK ==="

[[ "$(id -gn labdev)" == "labdevelopers" ]]
[[ "$(id -gn labops)" == "laboperators" ]]
[[ "$(id -gn labaudit)" == "labauditors" ]]

echo "Primary Group Check: PASS"

# 공유 그룹 소속 검사
echo
echo "=== SHARED GROUP CHECK ==="

for user in labdev labops labaudit
do
    if id -nG "$user" |
        grep -Eq '(^|[[:space:]])labshared($|[[:space:]])'
    then
        echo "[PASS] $user"
    else
        echo "[FAIL] $user"
        exit 1
    fi
done

# 관리자 인증 확인
echo
echo "=== SUDO AUTHENTICATION ==="

if ! sudo -n true
then
    echo "STOP: Run sudo -v before setup."
    exit 1
fi

for user in labdev labops labaudit
do
    sudo -n -u "$user" true
done

echo "Sudo Authentication: PASS"

# ACL 기준 파일의 대상 경로 검증
echo
echo "=== ACL BASELINE PATH CHECK ==="

EXPECTED_PATHS="$(printf '%s\n' \
    'app/inventory-app.sh' \
    'config/server.conf' \
    'data/inventory.csv' \
    'logs/application.log')"

ACTUAL_PATHS="$(awk \
    '/^# file: / {sub(/^# file: /, ""); print}' \
    "$BASELINE/acl-baseline.txt")"

if [[ "$ACTUAL_PATHS" != "$EXPECTED_PATHS" ]]
then
    echo "STOP: Unexpected ACL baseline paths."
    exit 1
fi

echo "ACL Baseline Path Check: PASS"

# SHA-256 기준 파일의 대상 경로 검증
echo
echo "=== CHECKSUM BASELINE PATH CHECK ==="

EXPECTED_CHECKSUM_PATHS="$(printf '%s\n' \
    'app/inventory-app.sh' \
    'config/server.conf' \
    'data/inventory.csv')"

ACTUAL_CHECKSUM_PATHS="$(awk '{print $2}' \
    "$BASELINE/source-checksums.sha256")"

if [[ "$ACTUAL_CHECKSUM_PATHS" != "$EXPECTED_CHECKSUM_PATHS" ]]
then
    echo "STOP: Unexpected checksum baseline paths."
    exit 1
fi

echo "Checksum Baseline Path Check: PASS"

# 새로운 독립 실습 경로 생성
echo
echo "=== CREATE ISOLATED LAB ==="

LAB_PARENT="$(mktemp -d \
    /tmp/day06-incident.replay.XXXXXX)"

TARGET="$LAB_PARENT/server"

chmod 755 "$LAB_PARENT"

mkdir -m 755 "$TARGET"

for dir in app config data logs
do
    mkdir -m 755 "$TARGET/$dir"
done

mkdir -m 700 \
    "$TARGET/backup" \
    "$TARGET/reports"

echo "Isolated Directory Creation: PASS"

# 기준 데이터 복사
echo
echo "=== COPY SAMPLE FILES ==="

cp "$BASELINE/inventory-app.sh" \
    "$TARGET/app/inventory-app.sh"

cp "$BASELINE/server.conf" \
    "$TARGET/config/server.conf"

cp "$BASELINE/inventory.csv" \
    "$TARGET/data/inventory.csv"

# 기존 로그를 복사하지 않고 빈 파일 생성
touch "$TARGET/logs/application.log"

# 검증 기준 파일 복사
cp "$BASELINE/source-checksums.sha256" \
    "$TARGET/reports/"

cp "$BASELINE/acl-baseline.txt" \
    "$TARGET/reports/"

cp "$BASELINE/access-baseline.txt" \
    "$TARGET/reports/"

chmod 600 "$TARGET/reports/"*

echo "Sample File Copy: PASS"

# 기준 데이터의 실제 SHA-256 검증
echo
echo "=== SOURCE INTEGRITY CHECK ==="

(
    cd "$TARGET"
    sha256sum -c reports/source-checksums.sha256
)

echo "Source Integrity: PASS"

# 파일 소유권 및 ACL 복원
echo
echo "=== RESTORE OWNERSHIP AND ACL ==="

(
    cd "$TARGET"

    sudo -n setfacl \
        --restore=reports/acl-baseline.txt
)

echo "ACL Restoration: PASS"

# 복원된 ACL과 기준 정보 비교
echo
echo "=== ACL BASELINE COMPARISON ==="

(
    cd "$TARGET"

    sudo -n getfacl \
        app/inventory-app.sh \
        config/server.conf \
        data/inventory.csv \
        logs/application.log |
        diff -u reports/acl-baseline.txt -
)

echo "ACL Baseline Comparison: PASS"

# 권한 적용 이후 파일 무결성 재검증
echo
echo "=== POST-RESTORE INTEGRITY CHECK ==="

(
    cd "$TARGET"

    sudo -n sha256sum \
        -c reports/source-checksums.sha256
)

echo "Post-Restore Integrity: PASS"

# 애플리케이션 실행 조건 검사
echo
echo "=== APPLICATION PRECHECK ==="

sudo -n -u labops \
    test -r "$TARGET/app/inventory-app.sh"

sudo -n -u labops \
    test -x "$TARGET/app/inventory-app.sh"

sudo -n -u labops \
    test -r "$TARGET/config/server.conf"

sudo -n -u labops \
    test -r "$TARGET/data/inventory.csv"

sudo -n -u labops \
    test -w "$TARGET/logs/application.log"

sudo -n -u labops \
    /bin/bash -n "$TARGET/app/inventory-app.sh"

HEADER="$(sudo -n head -n 1 \
    "$TARGET/app/inventory-app.sh")"

[[ "$HEADER" == '#!/usr/bin/env bash' ]]

echo "Application Precheck: PASS"

# 최초 로그 파일이 비어 있는지 확인
echo
echo "=== EMPTY LOG CHECK ==="

sudo -n test ! -s \
    "$TARGET/logs/application.log"

echo "Empty Log Check: PASS"

# 환경 구성 결과 출력
echo
echo "=== SETUP SUMMARY ==="

echo "Setup Result: PASS"
echo "Lab Directory: $TARGET"
echo "Application Execution: NOT RUN"
echo "Reproducibility Verification: PENDING"
