
#!/usr/bin/env bash

set -euo pipefail

# 실습 서버의 기준 경로 확인
BASE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

CONFIG="$BASE_DIR/config/server.conf"
DATA="$BASE_DIR/data/inventory.csv"
LOG="$BASE_DIR/logs/application.log"

# 필수 파일의 읽기 권한 확인
if [[ ! -r "$CONFIG" || ! -r "$DATA" ]]
then
    echo "ERROR: Required configuration or data is unavailable."
    exit 1
fi

# 설정 파일에서 정상 동작 확인 주기 조회
INTERVAL="$(awk -F= '$1 == "HEARTBEAT_INTERVAL" {print $2}' "$CONFIG")"

# 확인 주기가 1~60초 범위인지 검사
if [[ ! "$INTERVAL" =~ ^([1-9]|[1-5][0-9]|60)$ ]]
then
    echo "ERROR: Invalid heartbeat interval."
    exit 1
fi

# 로그 기록 함수
write_log() {
    printf '%s %s\n' \
        "$(date '+%Y-%m-%d %H:%M:%S')" \
        "$*" >> "$LOG"
}

# 정상 종료 요청 처리
shutdown() {
    write_log "INFO Application stopped PID=$$"
    exit 0
}

trap shutdown TERM INT

# 애플리케이션 실행 시작
write_log "INFO Application started PID=$$"

# 무한 반복을 방지하기 위해 최대 12회 실행
for ((i=1; i<=12; i++))
do
    if [[ ! -r "$DATA" ]]
    then
        write_log "ERROR Inventory data unavailable"
        exit 1
    fi

    TOTAL="$(awk -F, 'NR > 1 {sum += $3} END {print sum+0}' "$DATA")"

    write_log "INFO Heartbeat=$i TotalQuantity=$TOTAL"

    sleep "$INTERVAL"
done

write_log "INFO Application completed PID=$$"
