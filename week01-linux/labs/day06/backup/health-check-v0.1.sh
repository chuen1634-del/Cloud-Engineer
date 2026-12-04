#!/usr/bin/env bash

set -u
set -o pipefail

# 점검 결과 카운터 초기화
PASS_COUNT=0
WARN_COUNT=0
FAIL_COUNT=0

# 점검 결과 출력 함수
record_result() {
    local status="$1"
    local message="$2"

    case "$status" in
        PASS)
            PASS_COUNT=$((PASS_COUNT + 1))
            ;;
        WARN)
            WARN_COUNT=$((WARN_COUNT + 1))
            ;;
        FAIL)
            FAIL_COUNT=$((FAIL_COUNT + 1))
            ;;
        *)
            printf '[FAIL] Unknown status: %s\n' "$status"
            FAIL_COUNT=$((FAIL_COUNT + 1))
            return
            ;;
    esac

    printf '[%s] %s\n' "$status" "$message"
}

# 최종 점검 결과 출력 함수
print_summary() {
    echo
    echo "=== HEALTH CHECK SUMMARY ==="

    printf 'PASS: %d\n' "$PASS_COUNT"
    printf 'WARN: %d\n' "$WARN_COUNT"
    printf 'FAIL: %d\n' "$FAIL_COUNT"

    printf 'TOTAL: %d\n' \
        "$((PASS_COUNT + WARN_COUNT + FAIL_COUNT))"

    if (( FAIL_COUNT > 0 ))
    then
        echo "Overall Status: FAIL"
        return 1

    elif (( WARN_COUNT > 0 ))
    then
        echo "Overall Status: WARN"
        return 2

    else
        echo "Overall Status: PASS"
        return 0
    fi
}

# 스크립트 기본 기능 테스트
case "${1:-}" in
    --test-pass)
        record_result PASS "Test successful"
        ;;
    --test-warn)
        record_result PASS "Test successful"
        record_result WARN "Warning detected"
        ;;
    --test-fail)
        record_result PASS "Test successful"
        record_result WARN "Warning detected"
        record_result FAIL "Failure detected"
        ;;
    *)
        echo "Usage: health-check.sh --test-pass|--test-warn|--test-fail"
        exit 1
        ;;
esac

# 최종 결과 반환
print_summary
exit "$?"
