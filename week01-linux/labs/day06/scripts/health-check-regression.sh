#!/usr/bin/env bash

set -u
set -o pipefail

export LC_ALL=C

# 실습 기본 경로 설정
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "$BASE_DIR" || exit 1

CHECKER="$BASE_DIR/scripts/health-check.sh"

HC_LAB="${1:-}"
INC_LAB="${2:-}"

# 검증 결과 카운터 초기화
CHECKED=0
FAILED=0

# 실습 대상 경로 확인
if [[ "$HC_LAB" != /tmp/day06-incident.healthcheck.*/server ]] ||
   [[ ! -d "$HC_LAB" ]] ||
   [[ "$INC_LAB" != /tmp/day06-incident.*/server ]] ||
   [[ ! -d "$INC_LAB" ]]
then
    echo "STOP: Invalid lab directory"
    exit 1
fi

# 관리자 인증 확인
if ! sudo -n true
then
    echo "STOP: Sudo authentication required"
    exit 1
fi

# 명령어 실행 결과 검증 함수
verify_check() {
    local title="$1"
    local expected="$2"
    local actual

    shift 2

    echo
    echo "=== $title ==="

    "$@"
    actual=$?

    echo "Expected Exit Code: $expected"
    echo "Actual Exit Code: $actual"

    if [[ "$actual" == "$expected" ]]
    then
        echo "Regression Verification: PASS"
    else
        echo "Regression Verification: FAIL"
        FAILED=$((FAILED + 1))
    fi

    CHECKED=$((CHECKED + 1))
}

# 최초 버전의 개발 구조 및 기본 기능 검증
verify_legacy_v01() {
    local backup="backup/health-check-v0.1.sh"
    local mode expected actual version_rc

    echo "=== LEGACY V0.1 STRUCTURE ==="

    grep -Eq '^[[:space:]]*VERSION=' "$backup"
    version_rc=$?

    if [[ "$version_rc" != 1 ]]
    then
        echo "Legacy Version Declaration Check: FAIL"
        return 1
    fi

    echo "Legacy Version Declaration: Not defined"
    echo "Legacy Version Declaration Check: PASS"

    # 최초 버전의 기본 기능 검사
    for mode in pass warn fail
    do
        case "$mode" in
            pass) expected=0 ;;
            warn) expected=2 ;;
            fail) expected=1 ;;
        esac

        echo "=== LEGACY BASIC $mode TEST ==="

        bash "$backup" "--test-$mode"
        actual=$?

        echo "Expected Exit Code: $expected"
        echo "Actual Exit Code: $actual"

        if [[ "$actual" != "$expected" ]]
        then
            echo "Legacy Function Verification: FAIL"
            return 1
        fi
    done

    echo "Legacy Function Verification: PASS"

    return 0
}

echo "=== HEALTH CHECK V1.0 FINAL REGRESSION ==="

# 기존 기능 회귀 테스트
verify_check "BASH SYNTAX" 0 \
    bash -n "$CHECKER"

verify_check "BASIC PASS" 0 \
    "$CHECKER" --test-pass

verify_check "BASIC WARN" 2 \
    "$CHECKER" --test-warn

verify_check "BASIC FAIL" 1 \
    "$CHECKER" --test-fail

verify_check "THRESHOLD TEST" 1 \
    "$CHECKER" --test-thresholds

verify_check "PROCESS STATE TEST" 1 \
    "$CHECKER" --test-process-states

verify_check "RESOURCE CHECK" 0 \
    "$CHECKER" --resources

verify_check "FILE HEALTH CHECK" 0 \
    "$CHECKER" --files "$HC_LAB"

verify_check "DATA HEALTH CHECK" 0 \
    "$CHECKER" --data "$HC_LAB"

verify_check "ORIGINAL INCIDENT FILE CHECK" 0 \
    "$CHECKER" --files "$INC_LAB"

verify_check "ORIGINAL INCIDENT DATA CHECK" 0 \
    "$CHECKER" --data "$INC_LAB"

verify_check "ORIGINAL SOURCE INTEGRITY" 0 \
    sha256sum -c reports/source-checksums.sha256

# 버전별 백업 파일 검증
echo
echo "=== BACKUP VERSION VERIFICATION ==="

for version in 0.1 0.2 0.3 0.4 0.5
do
    verify_check "BACKUP V$version SYNTAX" 0 \
        bash -n "backup/health-check-v${version}.sh"

    if [[ "$version" == 0.1 ]]
    then
        verify_check "BACKUP V0.1 LEGACY VALIDATION" 0 \
            verify_legacy_v01
    else
        verify_check "BACKUP V$version VERSION" 0 \
            grep -Fx "VERSION=\"$version\"" \
            "backup/health-check-v${version}.sh"
    fi
done

# 기존 장애 자동 탐지 증빙 확인
echo
echo "=== INCIDENT DETECTION EVIDENCE ==="

for incident in 007 008 009 010 011
do
    verify_check "LAB-INC-$incident EVIDENCE" 0 \
        grep -Fx \
        "LAB-INC-$incident Automated Detection: PASS" \
        "reports/health-check-inc${incident}-test.txt"
done

# 통합 점검 테스트 증빙 확인
echo
echo "=== INTEGRATED TEST EVIDENCE ==="

verify_check "NORMAL TEST EVIDENCE" 0 \
    grep -Fx \
    'Integrated Health Check Verification: PASS' \
    reports/health-check-v1.0-normal-test.txt

verify_check "WARN TEST EVIDENCE" 0 \
    grep -Fx \
    'HC-TEST-001 Integrated WARN: PASS' \
    reports/health-check-v1.0-warn-test.txt

verify_check "FAIL TEST EVIDENCE" 0 \
    grep -Fx \
    'HC-TEST-002 Integrated FAIL: PASS' \
    reports/health-check-v1.0-fail-test.txt

verify_check "COMBINED TEST EVIDENCE" 0 \
    grep -Fx \
    'HC-TEST-003 Combined Failure: PASS' \
    reports/health-check-v1.0-combined-test.txt

# 최종 회귀 테스트 결과 집계
echo
echo "=== FINAL REGRESSION SUMMARY ==="

echo "Total Verification Checks: $CHECKED"
echo "Passed Verification Checks: $((CHECKED - FAILED))"
echo "Failed Verification Checks: $FAILED"

if [[ "$CHECKED" == 31 && "$FAILED" == 0 ]]
then
    echo "V1.0 Final Regression: PASS"
    exit 0
else
    echo "V1.0 Final Regression: FAIL"
    exit 1
fi
