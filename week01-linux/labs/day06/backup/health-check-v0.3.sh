#!/usr/bin/env bash

set -u
set -o pipefail

export LC_ALL=C

# 스크립트 버전
VERSION="0.3"

# 점검 결과 카운터
PASS_COUNT=0
WARN_COUNT=0
FAIL_COUNT=0

# 리소스 사용률 임계값
WARN_THRESHOLD=80
FAIL_THRESHOLD=90

# 실습 서버의 기준 경로
BASE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)" || exit 1

# 점검 결과 기록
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
            FAIL_COUNT=$((FAIL_COUNT + 1))
            printf '[FAIL] Unknown status\n'
            return
            ;;
    esac

    printf '[%s] %s\n' "$status" "$message"
}

# 리소스 사용률 판정
evaluate_usage() {
    local name="$1"
    local usage="$2"

    if [[ ! "$usage" =~ ^(0|[1-9][0-9]?|100)$ ]]
    then
        record_result FAIL "$name: Invalid measurement"

    elif (( usage >= FAIL_THRESHOLD ))
    then
        record_result FAIL "$name Usage: ${usage}%"

    elif (( usage >= WARN_THRESHOLD ))
    then
        record_result WARN "$name Usage: ${usage}%"

    else
        record_result PASS "$name Usage: ${usage}%"
    fi
}

# CPU 누적 시간 조회
read_cpu_times() {
    awk '
        $1 == "cpu" {
            total = 0
            for (i = 2; i <= 9; i++)
                total += $i

            idle = $5 + $6

            printf "%.0f %.0f\n", total, idle
            found = 1
            exit
        }

        END {
            if (!found)
                exit 1
        }
    ' /proc/stat
}

# CPU 사용률 점검
check_cpu() {
    local first second
    local total1 idle1 total2 idle2
    local delta_total delta_idle usage

    if ! first="$(read_cpu_times)"
    then
        record_result FAIL "CPU: Initial measurement failed"
        return
    fi

    sleep 1

    if ! second="$(read_cpu_times)"
    then
        record_result FAIL "CPU: Second measurement failed"
        return
    fi

    read -r total1 idle1 <<< "$first"
    read -r total2 idle2 <<< "$second"

    delta_total=$((total2 - total1))
    delta_idle=$((idle2 - idle1))

    if (( delta_total <= 0 ||
          delta_idle < 0 ||
          delta_idle > delta_total ))
    then
        record_result FAIL "CPU: Invalid measurement"
        return
    fi

    usage=$(((delta_total - delta_idle) * 100 / delta_total))

    evaluate_usage CPU "$usage"
}

# 메모리 사용률 점검
check_memory() {
    local usage

    if ! usage="$(free -b | awk '
        $1 == "Mem:" && $2 > 0 {
            printf "%d\n", (($2 - $7) * 100) / $2
            found = 1
        }
        END {
            if (!found)
                exit 1
        }
    ')"
    then
        record_result FAIL "Memory: Measurement failed"
        return
    fi

    evaluate_usage Memory "$usage"
}

# 디스크 사용률 점검
check_disk() {
    local usage

    if ! usage="$(df -P "$BASE_DIR" | awk '
        NR == 2 {
            sub(/%$/, "", $5)
            print $5
        }
    ')"
    then
        record_result FAIL "Disk: Measurement failed"
        return
    fi

    evaluate_usage Disk "$usage"
}
# 프로세스 상태 판정
evaluate_process_state() {
    local state="$1"

    case "$state" in
        R|S)
            record_result PASS "Process State: $state"
            ;;
        D)
            record_result WARN "Process State: D (I/O wait)"
            ;;
        T|t)
            record_result FAIL "Process State: Stopped or traced"
            ;;
        Z)
            record_result FAIL "Process State: Zombie"
            ;;
        X|x)
            record_result FAIL "Process State: Dead"
            ;;
        I)
            record_result PASS "Process State: Idle"
            ;;
        *)
            record_result FAIL "Process State: Unknown"
            ;;
    esac
}

# 지정된 PID의 프로세스 상태 확인
check_process() {
    local pid="$1"
    local state
    local rc

    # PID 형식 검사
    if [[ ! "$pid" =~ ^[1-9][0-9]*$ ]]
    then
        record_result FAIL "Process: Invalid PID"
        return
    fi

    # 프로세스 상태 조회
    state="$(ps -p "$pid" -o stat=)"
    rc=$?

    if (( rc != 0 ))
    then
        if (( rc == 1 )) && [[ -z "$state" ]]
        then
            record_result WARN "Process PID=$pid: Not found or unavailable"
        else
            record_result FAIL "Process lookup failed"
        fi
        return
    fi

    if [[ -z "$state" ]]
    then
        record_result FAIL "Process: Empty state"
        return
    fi

    # PID 및 핵심 상태값 출력
    echo "Process PID: $pid"

    evaluate_process_state "${state:0:1}"
}

# 최종 결과 집계
print_summary() {
    local total

    total=$((PASS_COUNT + WARN_COUNT + FAIL_COUNT))

    echo
    echo "=== HEALTH CHECK SUMMARY ==="

    printf 'PASS: %d\n' "$PASS_COUNT"
    printf 'WARN: %d\n' "$WARN_COUNT"
    printf 'FAIL: %d\n' "$FAIL_COUNT"
    printf 'TOTAL: %d\n' "$total"

    if (( total == 0 ))
    then
        echo "Overall Status: FAIL"
        echo "No checks performed"
        return 1

    elif (( FAIL_COUNT > 0 ))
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

echo "Health Check Version: $VERSION"

# 실행 모드 선택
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
    --test-thresholds)
        for value in 0 79 80 89 90 100 INVALID
        do
            evaluate_usage Test "$value"
        done
        ;;
    --resources)
        echo "=== SYSTEM RESOURCE CHECK ==="
        check_cpu
        check_memory
        check_disk
        ;;
    --process)
        echo "=== PROCESS HEALTH CHECK ==="
        check_process "${2:-}"
        ;;
    --test-process-states)
        for state in R S D T t Z X I UNKNOWN
        do
            echo "Testing State: $state"
            evaluate_process_state "$state"
        done
        ;;
    *)
        echo "Usage: health-check.sh [MODE]"
        echo "Modes:"
        echo "  --resources"
        echo "  --test-pass"
        echo "  --test-warn"
        echo "  --test-fail"
        echo "  --test-thresholds"
        echo "  --process PID"
        echo "  --test-process-states"
        exit 1
        ;;
esac

print_summary
exit "$?"
