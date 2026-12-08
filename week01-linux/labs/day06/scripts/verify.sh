#!/usr/bin/env bash

set -u
set -o pipefail

export LC_ALL=C

# 스크립트 및 검증 대상 경로 설정
BASE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)" ||
    exit 1

CHECKER="$BASE_DIR/scripts/health-check.sh"
TARGET="${1:-}"

# 검증 결과 카운터
CHECKED=0
FAILED=0
ALLOWED=0
DENIED=0

TEST_PID=""

# 테스트 프로세스 정리
cleanup() {
    if [[ -n "$TEST_PID" ]]
    then
        kill -TERM "$TEST_PID" 2>/dev/null || true
        wait "$TEST_PID" 2>/dev/null || true
    fi
}

trap cleanup EXIT

echo "=== DAY06 REPRODUCIBILITY VERIFICATION ==="

# root 계정 실행 제한
if (( EUID == 0 ))
then
    echo "STOP: Run as a regular user."
    exit 1
fi

# 신규 실습 환경만 검증 대상으로 허용
if [[ ! "$TARGET" =~ ^/tmp/day06-incident\.replay\.[a-zA-Z0-9]{6}/server$ ]] ||
   [[ ! -d "$TARGET" ]] ||
   [[ "$(realpath "$TARGET")" != "$TARGET" ]]
then
    echo "STOP: Invalid replay lab directory."
    exit 1
fi

# 관리자 인증 확인
if ! sudo -n true
then
    echo "STOP: Run sudo -v before verification."
    exit 1
fi

# 필수 실습 파일 확인
for file in \
    app/inventory-app.sh \
    config/server.conf \
    data/inventory.csv \
    logs/application.log \
    reports/source-checksums.sha256 \
    reports/acl-baseline.txt \
    reports/access-baseline.txt
do
    if [[ ! -f "$TARGET/$file" ]] ||
       [[ -L "$TARGET/$file" ]]
    then
        echo "STOP: Invalid lab file: $file"
        exit 1
    fi
done

# 기준 정보가 저장소와 일치하는지 확인
for file in \
    source-checksums.sha256 \
    acl-baseline.txt \
    access-baseline.txt
do
    if ! cmp -s \
        "$BASE_DIR/baseline/$file" \
        "$TARGET/reports/$file"
    then
        echo "STOP: Baseline mismatch: $file"
        exit 1
    fi
done

echo "Baseline Comparison: PASS"

# 검증 결과 집계 함수
record_check() {
    local title="$1"
    local expected="$2"
    local actual="$3"

    CHECKED=$((CHECKED + 1))

    if [[ "$expected" == "$actual" ]]
    then
        echo "[PASS] $title"
        return 0
    else
        echo "[FAIL] $title"
        echo "Expected: $expected"
        echo "Actual: $actual"

        FAILED=$((FAILED + 1))
        return 1
    fi
}

# 명령어 실행 및 종료 상태 검증
verify_command() {
    local title="$1"
    local expected="$2"
    local actual

    shift 2

    "$@"
    actual=$?

    record_check "$title" "$expected" "$actual"
}

# 원본 파일 무결성 확인
check_integrity() {
    (
        cd "$TARGET" || exit 1

        sudo -n sha256sum \
            -c reports/source-checksums.sha256
    )
}

# ACL 및 소유권 비교
check_acl() {
    (
        cd "$TARGET" || exit 1

        sudo -n getfacl \
            app/inventory-app.sh \
            config/server.conf \
            data/inventory.csv \
            logs/application.log |
            diff -u reports/acl-baseline.txt -
    )
}

# 사용자별 실제 접근 권한 검사
verify_access_matrix() {
    local user file expected_permission
    local flag symbol expected actual
    local key
    local rows=0

    declare -A SEEN=()

    while IFS='|' read -r user file expected_permission
    do
        # 각 항목의 불필요한 공백 제거
        read -r user <<< "$user"
        read -r file <<< "$file"
        read -r expected_permission <<< "$expected_permission"

        [[ -z "$user" ]] && continue

        # 허용된 가상 실습 계정만 사용
        case "$user" in
            labdev|labops|labaudit) ;;
            *) return 1 ;;
        esac

        # 허용된 실습 파일만 검사
        case "$file" in
            app/inventory-app.sh|config/server.conf|data/inventory.csv|logs/application.log)
                ;;
            *)
                return 1
                ;;
        esac

        # 권한 문자열 형식 검사
        if [[ ! "$expected_permission" =~ ^[r-][w-][x-]$ ]]
        then
            return 1
        fi

        # 중복 사용자 및 파일 조합 방지
        key="$user:$file"

        if [[ -n "${SEEN[$key]:-}" ]]
        then
            return 1
        fi

        SEEN[$key]=1
        rows=$((rows + 1))

        # 실습 사용자 실행 가능 여부 확인
        sudo -n -u "$user" true || return 1

        # 읽기, 쓰기, 실행 권한 각각 확인
        for flag in r w x
        do
            case "$flag" in
                r) symbol="${expected_permission:0:1}" ;;
                w) symbol="${expected_permission:1:1}" ;;
                x) symbol="${expected_permission:2:1}" ;;
            esac

            if [[ "$symbol" == "$flag" ]]
            then
                expected="ALLOW"
                ALLOWED=$((ALLOWED + 1))
            else
                expected="DENY"
                DENIED=$((DENIED + 1))
            fi

            # 권한 거부와 sudo 실행 오류를 구분
            sudo -n -u "$user" /bin/bash -c '
                if test "$1" "$2"
                then
                    exit 0
                else
                    exit 3
                fi
            ' bash "-$flag" "$TARGET/$file"

            actual=$?

            case "$actual" in
                0) actual="ALLOW" ;;
                3) actual="DENY" ;;
                *) actual="ERROR" ;;
            esac

            record_check \
                "$user | $file | $flag | $expected" \
                "$expected" "$actual" || true
        done

    done < "$TARGET/reports/access-baseline.txt"

    [[ "$rows" == 12 ]] &&
    [[ "$ALLOWED" == 15 ]] &&
    [[ "$DENIED" == 21 ]]
}

# 애플리케이션 로그 개수 검사
check_log_count() {
    local count

    count="$(sudo -n awk 'END {print NR}' \
        "$TARGET/logs/application.log")" ||
        return 1

    echo "Application Log Lines: $count"

    [[ "$count" == 14 ]]
}

# Health Check 실행 및 정상 집계 확인
check_health_mode() {
    local expected_total="$1"
    local output
    local actual

    shift

    output="$("$CHECKER" "$@" 2>&1)"
    actual=$?

    printf '%s\n' "$output"

    [[ "$actual" == 0 ]] &&
    grep -Fxq "PASS: $expected_total" <<< "$output" &&
    grep -Fxq 'WARN: 0' <<< "$output" &&
    grep -Fxq 'FAIL: 0' <<< "$output" &&
    grep -Fxq "TOTAL: $expected_total" <<< "$output" &&
    grep -Fxq 'Overall Status: PASS' <<< "$output"
}

# 1. 실행 전 환경 검증
echo
echo "=== SECTION 1: BASELINE VERIFICATION ==="

verify_command "Application Syntax" 0 \
    sudo -n -u labops /bin/bash -n \
    "$TARGET/app/inventory-app.sh" || exit 1

verify_command "Pre-run Source Integrity" 0 \
    check_integrity || exit 1

verify_command "Pre-run ACL Comparison" 0 \
    check_acl || exit 1

verify_command "Initial Empty Log" 0 \
    sudo -n test ! -s \
    "$TARGET/logs/application.log" || exit 1

# 2. 사용자별 접근 권한 검증
echo
echo "=== SECTION 2: ACCESS PERMISSION MATRIX ==="

verify_access_matrix || exit 1

echo "Expected Allow Checks: $ALLOWED"
echo "Expected Deny Checks: $DENIED"
echo "Total Access Checks: 36"

if (( FAILED != 0 ))
then
    echo "STOP: Access permission mismatch."
    exit 1
fi

echo "Access Matrix Verification: PASS"

# 3. 실제 애플리케이션 실행
echo
echo "=== SECTION 3: APPLICATION EXECUTION ==="

verify_command "Application Execution" 0 \
    sudo -n -u labops \
    "$TARGET/app/inventory-app.sh" || exit 1

verify_command "Application Log Count" 0 \
    check_log_count || exit 1

# 4. Health Check 개별 기능 검증
echo
echo "=== SECTION 4: HEALTH CHECK VERIFICATION ==="

verify_command "File Health Check 12/12" 0 \
    check_health_mode 12 \
    --files "$TARGET" || exit 1

verify_command "Data Health Check 8/8" 0 \
    check_health_mode 8 \
    --data "$TARGET" || exit 1

# 테스트용 프로세스 생성
sleep 120 &
TEST_PID=$!

# 5. 통합 검사
echo
echo "=== SECTION 5: INTEGRATED HEALTH CHECK ==="

verify_command "Integrated Health Check 24/24" 0 \
    check_health_mode 24 \
    --all "$TARGET" "$TEST_PID" || exit 1

# 테스트 프로세스 정리
cleanup
TEST_PID=""

echo "Test Process Cleanup: COMPLETE"

# 6. 실행 후 기존 기준 유지 확인
echo
echo "=== SECTION 6: POST-RUN VERIFICATION ==="

verify_command "Post-run Source Integrity" 0 \
    check_integrity || exit 1

verify_command "Post-run ACL Comparison" 0 \
    check_acl || exit 1

# 최종 검증 결과
echo
echo "=== REPRODUCIBILITY SUMMARY ==="

echo "Total Verification Checks: $CHECKED"
echo "Passed Verification Checks: $((CHECKED - FAILED))"
echo "Failed Verification Checks: $FAILED"

if [[ "$CHECKED" == 47 && "$FAILED" == 0 ]]
then
    echo "Reproducibility Verification: PASS"
    exit 0
else
    echo "Reproducibility Verification: FAIL"
    exit 1
fi
