#!/usr/bin/env bash

set -u
set -o pipefail

export LC_ALL=C

# 스크립트 버전
VERSION="1.0"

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
# 파일 내용 무결성 검사
check_integrity() {
    local target="$1"

    if (
        cd "$target" || exit 1
        sudo -n sha256sum -c reports/source-checksums.sha256
    )
    then
        record_result PASS "Source Integrity"
    else
        record_result FAIL "Source Integrity"
    fi
}

# ACL 및 소유권 비교
check_acl() {
    local target="$1"

    if (
        cd "$target" || exit 1

        sudo -n getfacl \
            app/inventory-app.sh \
            config/server.conf \
            data/inventory.csv \
            logs/application.log |
        diff -u reports/acl-baseline.txt -
    )
    then
        record_result PASS "ACL and Ownership"
    else
        record_result FAIL "ACL and Ownership"
    fi
}

# 애플리케이션 실행 환경 검사
check_script() {
    local target="$1"
    local header

    if header="$(sudo -n head -n 1 \
        "$target/app/inventory-app.sh")" &&
       [[ "$header" == '#!/usr/bin/env bash' ]]
    then
        record_result PASS "Application Shebang"
    else
        record_result FAIL "Application Shebang"
    fi

    if sudo -n -u labops /bin/bash -n \
        "$target/app/inventory-app.sh"
    then
        record_result PASS "Application Syntax"
    else
        record_result FAIL "Application Syntax"
    fi
}
# Heartbeat 설정값 검사
check_configuration() {
    local target="$1"
    local interval

    if ! interval="$(sudo -n -u labops awk -F= '
        $1 == "HEARTBEAT_INTERVAL" {
            print $2
            count++
        }
        END {
            if (count != 1)
                exit 1
        }
    ' "$target/config/server.conf")"
    then
        record_result FAIL "Heartbeat Configuration: Missing or unreadable"
        return
    fi

    if [[ "$interval" =~ ^([1-9]|[1-5][0-9]|60)$ ]]
    then
        record_result PASS "Heartbeat Interval: ${interval}s"
    else
        record_result FAIL "Heartbeat Configuration: Invalid value"
    fi
}
# 지정 계정의 파일 접근 가능 여부 검사
check_access() {
    local target="$1"
    local permission="$2"
    local path="$3"
    local label="$4"

    if sudo -n -u labops test \
        "$permission" "$target/$path"
    then
        record_result PASS "$label"
    else
        record_result FAIL "$label"
    fi
}

# 운영 계정 기준 접근 권한 종합 검사
check_operator_permissions() {
    local target="$1"

    if sudo -n -u labops true
    then
        record_result PASS "Operator Account Available"
    else
        record_result FAIL "Operator Account Unavailable"
        return
    fi

    check_access "$target" -r \
        app/inventory-app.sh "Application Read Access"

    check_access "$target" -x \
        app/inventory-app.sh "Application Execute Access"

    check_access "$target" -r \
        config/server.conf "Configuration Read Access"

    check_access "$target" -r \
        data/inventory.csv "Inventory Read Access"

    check_access "$target" -w \
        logs/application.log "Log Write Access"
}
# 파일 및 접근 권한 종합 점검
check_files() {
    local target="$1"

    if [[ "$target" != /tmp/day06-incident.*/server ]] ||
       [[ ! -d "$target" ]]
    then
        record_result FAIL "Invalid Incident Lab Directory"
        return
    fi

    record_result PASS "Target Directory"

    check_integrity "$target"
    check_acl "$target"
    check_script "$target"
    check_configuration "$target"
    check_operator_permissions "$target"
}
# 업무 데이터 검사
check_inventory_data() {
    local target="$1"
    local data="$target/data/inventory.csv"
    local output
    local header_ok fields_ok ids_ok quantity_ok
    local records total

    # 재고 데이터 구조 및 수량 분석
    if ! output="$(sudo -n -u labops awk -F, '
        BEGIN {
            header_ok = 0
            fields_ok = 1
            ids_ok = 1
            quantity_ok = 1
            records = 0
            total = 0
        }

        NR == 1 {
            header_ok = ($0 == "ITEM_ID,ITEM_NAME,QUANTITY")
            next
        }

        NR > 1 {
            records++

            if (NF != 3)
                fields_ok = 0

            if ($1 == "" ||
                $1 ~ /[[:space:]]/ ||
                seen[$1]++)
                ids_ok = 0

            if ($3 !~ /^[0-9]+$/) {
                quantity_ok = 0
            } else {
                total += $3
            }
        }

        END {
            printf "%d %d %d %d %d %.0f\n", \
                header_ok, fields_ok, ids_ok, \
                quantity_ok, records, total
        }
    ' "$data")"
    then
        record_result FAIL "Inventory Data: Unreadable"
        return
    fi

    read -r header_ok fields_ok ids_ok quantity_ok \
        records total <<< "$output"

    # 헤더 검사
    if [[ "$header_ok" == 1 ]]
    then
        record_result PASS "Inventory CSV Header"
    else
        record_result FAIL "Inventory CSV Header"
    fi

    # 필드 개수 검사
    if [[ "$fields_ok" == 1 && "$records" != 0 ]]
    then
        record_result PASS "Inventory Field Structure"
    else
        record_result FAIL "Inventory Field Structure"
    fi

    # 품번 공백 및 중복 검사
    if [[ "$ids_ok" == 1 && "$records" != 0 ]]
    then
        record_result PASS "Inventory Item IDs"
    else
        record_result FAIL "Inventory Item IDs"
    fi

    # 재고 수량 형식 검사
    if [[ "$quantity_ok" == 1 && "$records" != 0 ]]
    then
        record_result PASS "Inventory Quantity Format"
    else
        record_result FAIL "Inventory Quantity Format"
    fi

    # 재고 레코드 개수 검사
    if [[ "$records" == 5 ]]
    then
        record_result PASS "Inventory Record Count: $records"
    else
        record_result FAIL "Inventory Record Count: $records"
    fi

    # 정상 기준 재고 합계 검사
    if [[ "$quantity_ok" == 1 && "$total" == 650 ]]
    then
        record_result PASS "Inventory Total Quantity: $total"
    else
        record_result FAIL "Inventory Total Quantity: $total"
    fi
}
# 최근 애플리케이션 실행 로그 검사
check_latest_log() {
    local target="$1"
    local log="$target/logs/application.log"

    if sudo -n -u labops tail -n 14 "$log" |
        awk '
            NR == 1 {
                if ($0 ~ /INFO Application started PID=[0-9]+$/) {
                    split($NF, p, "=")
                    pid = p[2]
                    started = 1
                }
            }

            NR >= 2 && NR <= 13 {
                expected = "Heartbeat=" (NR-1)

                if ($(NF-1) == expected &&
                    $NF == "TotalQuantity=650" &&
                    $0 ~ /INFO Heartbeat=/)
                    normal++
            }

            NR == 14 {
                if (started == 1 &&
                    $0 ~ /INFO Application completed PID=[0-9]+$/ &&
                    $NF == ("PID=" pid))
                    completed = 1
            }

            /ERROR/ {
                errors++
            }

            END {
                if (NR == 14 &&
                    started == 1 &&
                    normal == 12 &&
                    completed == 1 &&
                    errors == 0)
                    exit 0
                else
                    exit 1
            }
        '
    then
        record_result PASS "Latest Application Execution"
    else
        record_result FAIL "Latest Application Execution"
    fi
}
# 업무 데이터 및 로그 종합 점검
check_data_and_logs() {
    local target="$1"

    if [[ "$target" != /tmp/day06-incident.*/server ]] ||
       [[ ! -d "$target" ]]
    then
        record_result FAIL "Invalid Incident Lab Directory"
        return
    fi

    if ! sudo -n -u labops true
    then
        record_result FAIL "Operator Account Unavailable"
        return
    fi

    record_result PASS "Target Directory"

    check_inventory_data "$target"
    check_latest_log "$target"
}
# 전체 시스템 통합 점검
check_all() {
    local target="$1"
    local pid="$2"

    echo "=== INTEGRATED HEALTH CHECK ==="

    # 점검 대상 경로 사전 확인
    if [[ "$target" != /tmp/day06-incident.*/server ]] ||
       [[ ! -d "$target" ]]
    then
        record_result FAIL "Invalid Incident Lab Directory"
        return
    fi

    # 관리자 인증 상태 확인
    if ! sudo -n true
    then
        record_result FAIL "Sudo Authentication Required"
        return
    fi

    # 시스템 리소스 점검
    echo
    echo "=== SECTION 1: SYSTEM RESOURCES ==="

    check_cpu
    check_memory
    check_disk

    # 프로세스 상태 점검
    echo
    echo "=== SECTION 2: PROCESS STATE ==="

    check_process "$pid"

    # 파일 및 접근 권한 점검
    echo
    echo "=== SECTION 3: FILES AND PERMISSIONS ==="

    check_files "$target"

    # 업무 데이터 및 로그 점검
    echo
    echo "=== SECTION 4: DATA AND LOGS ==="

    check_data_and_logs "$target"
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
    --files)
        echo "=== FILE AND PERMISSION CHECK ==="
        check_files "${2:-}"
        ;;
    --data)
        echo "=== DATA AND LOG HEALTH CHECK ==="
        check_data_and_logs "${2:-}"
        ;;
    --all)
        check_all "${2:-}" "${3:-}"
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
        echo "  --files TARGET_DIRECTORY"
        echo "  --data TARGET_DIRECTORY"
        echo "  --all TARGET_DIRECTORY PID"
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
