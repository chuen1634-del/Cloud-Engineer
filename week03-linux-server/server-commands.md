# Linux Server Operations - Command Reference

## Day 01. Linux Server Architecture

### 1. 운영체제 및 Kernel

| 명령어 | 설명 |
|---|---|
| cat /etc/os-release | 운영체제 정보 조회 |
| uname -r | Kernel Release 확인 |
| uname -m | CPU Architecture 확인 |
| nproc | 사용 가능한 논리 CPU 수 조회 |

### 2. 시스템 리소스

| 명령어 | 설명 |
|---|---|
| free -h | 메모리 및 Swap 상태 조회 |
| df -h / | Root 파일 시스템 사용량 조회 |
| uptime | 시스템 가동 시간 및 Load Average 조회 |

### 3. Process 관리

| 명령어 | 설명 |
|---|---|
| ps -p 1 -o pid,comm,args | PID 1 프로세스 상세 조회 |
| pgrep -af "pattern" | 전체 명령행 기준 프로세스 검색 |

### 4. systemd 및 Service 관리

| 명령어 | 설명 |
|---|---|
| systemctl --version | systemd 버전 조회 |
| systemctl is-system-running | 시스템 운영 상태 조회 |
| systemctl list-units | Unit 목록 조회 |
| systemctl list-units --type=service --state=running --no-pager | 실행 중인 서비스 조회 |
| systemctl list-units --type=service --state=failed --no-pager | 실패 상태 서비스 조회 |
| systemctl status SERVICE --no-pager | 서비스 상세 상태 조회 |
| systemctl is-active SERVICE | 현재 서비스 활성 상태 조회 |
| systemctl is-enabled SERVICE | 서비스 자동 시작 관련 설정 조회 |

### 5. 주요 옵션

| 옵션 | 의미 |
|---|---|
| -h | 사람이 읽기 쉬운 단위로 출력 |
| -p | ps에서 특정 PID 지정 |
| -o | ps에서 출력 항목 지정 |
| -a | pgrep에서 PID 및 전체 명령행 출력 |
| -f | pgrep에서 전체 명령행 기준 검색 |
| --type=service | Service Unit으로 조회 범위 제한 |
| --state=running | 실행 중인 Unit 조회 |
| --state=failed | 실패한 Unit 조회 |
| --no-pager | 별도 페이지 뷰어 없이 출력 |

### 6. 주요 상태값

| 상태 | 의미 |
|---|---|
| running | 실행 중 또는 시스템 정상 운영 상태 |
| active | 서비스 활성 상태 |
| inactive | 서비스 비활성 상태 |
| failed | 서비스 실행 실패 상태 |
| degraded | 하나 이상의 Unit 실패 상태 |
| enabled | 자동 시작 관련 설정 존재 |
| disabled | 직접적인 자동 시작 설정 없음 |
| static | 일반적인 enable 대상이 아닌 Unit |
| masked | Unit 시작이 차단된 상태 |

## Day 02. Package Management

### 1. 패키지 관리 도구 및 Repository

| 명령어 | 설명 |
|---|---|
| apt --version | APT 버전 확인 |
| dpkg --version | dpkg 버전 확인 |
| dpkg --print-architecture | 패키지 아키텍처 확인 |
| ls -l /etc/apt/sources.list.d/ | 저장소 설정 파일 조회 |
| cat /etc/apt/sources.list.d/ubuntu.sources | Ubuntu 저장소 설정 확인 |

### 2. APT 패키지 관리

| 명령어 | 설명 |
|---|---|
| sudo apt update | 패키지 목록 갱신 |
| sudo apt upgrade | 설치된 패키지 업데이트 |
| apt list --upgradable | 업데이트 가능 패키지 조회 |
| apt search PACKAGE | 패키지 검색 |
| apt show PACKAGE | 패키지 상세 정보 조회 |
| apt policy PACKAGE | 설치 및 후보 버전 조회 |
| apt depends PACKAGE | 직접 의존성 조회 |
| sudo apt install PACKAGE | 패키지 설치 |
| sudo apt remove PACKAGE | 패키지 제거 |
| sudo apt purge PACKAGE | 패키지 및 관련 설정 제거 |
| sudo apt autoremove | 불필요한 자동 설치 의존성 제거 |

### 3. 설치 및 삭제 시뮬레이션

| 명령어 | 설명 |
|---|---|
| apt -s install PACKAGE | 설치 영향도 사전 확인 |
| apt -s remove PACKAGE | 삭제 영향도 사전 확인 |
| apt -s purge PACKAGE | 설정 포함 삭제 사전 확인 |
| apt -s autoremove | 불필요한 의존성 제거 사전 확인 |

### 4. dpkg 설치 상태 관리

| 명령어 | 설명 |
|---|---|
| dpkg -l PACKAGE | 설치 상태 및 버전 조회 |
| dpkg -L PACKAGE | 패키지가 설치한 파일 조회 |
| dpkg -S FILE | 파일의 소속 패키지 검색 |
| command -v COMMAND | 명령어 실행 경로 확인 |

### 5. 주요 패키지 상태

| 상태 | 의미 |
|---|---|
| ii | 정상 설치 상태 |
| rc | 제거 후 설정 파일 잔존 |
| iU | 패키지 압축 해제 후 설정 미완료 |
| iF | 패키지 설정 미완료 상태 |

### 6. jq JSON 데이터 처리

| 명령어 | 설명 |
|---|---|
| `jq '.' inventory.json` | JSON 전체 조회 |
| `jq '.status' inventory.json` | 특정 필드 조회 |
| `jq '.inventory \| length' inventory.json` | 배열 항목 수 계산 |
| `jq '[.inventory[].quantity] \| add' inventory.json` | 재고 수량 합계 계산 |
| `jq '.inventory[] \| select(.quantity >= 150)' inventory.json` | 조건에 맞는 항목 조회 |

### 7. 패키지 로그 관리

| 로그 파일 | 설명 |
|---|---|
| /var/log/apt/history.log | APT 작업 이력 |
| /var/log/dpkg.log | 패키지 설치 및 상태 변경 이력 |

### 8. 주요 옵션

| 옵션 | 의미 |
|---|---|
| -s | 실제 변경 없이 시뮬레이션 |
| -y | 확인 질문에 자동 동의 |
| -l | dpkg 패키지 상태 조회 |
| -L | dpkg 설치 파일 목록 조회 |
| -S | dpkg 파일 소속 패키지 검색 |


## Day 03. Systemd & Service

### 1. 서비스 생명주기 관리

| 명령어 | 기능 |
|---|---|
| sudo systemctl start SERVICE | 서비스 시작 |
| sudo systemctl stop SERVICE | 서비스 중지 |
| sudo systemctl restart SERVICE | 서비스 재시작 |
| sudo systemctl enable SERVICE | 자동 시작 설정 |
| sudo systemctl disable SERVICE | 자동 시작 해제 |
| sudo systemctl daemon-reload | Unit 설정 다시 읽기 |
| sudo systemctl reset-failed SERVICE | 실패 상태 초기화 |

### 2. 서비스 설정 및 속성 조회

| 명령어 | 기능 |
|---|---|
| systemctl cat SERVICE | Unit 설정 파일 조회 |
| systemctl show SERVICE | 서비스 속성 조회 |
| systemctl show SERVICE -p MainPID | Main Process ID 조회 |
| systemctl show SERVICE -p User | 실행 사용자 설정 조회 |
| systemctl show SERVICE -p Group | 실행 그룹 설정 조회 |
| systemctl show SERVICE -p Restart | 자동 재시작 정책 조회 |
| systemctl list-unit-files SERVICE | Unit 파일 등록 상태 확인 |
| systemd-analyze verify FILE | Unit 파일 사전 검증 |

### 3. 서비스 로그 조회

| 명령어 | 기능 |
|---|---|
| sudo journalctl -u SERVICE | 특정 서비스 로그 조회 |
| sudo journalctl -u SERVICE -n 10 --no-pager | 최근 로그 10개 조회 |
| sudo journalctl -u SERVICE -n 20 --no-pager | 최근 로그 20개 조회 |

### 4. 주요 Unit 설정

| 설정 | 기능 |
|---|---|
| Description | 서비스 설명 |
| After | 실행 순서 지정 |
| Type | 서비스 실행 유형 |
| User | 서비스 실행 사용자 |
| Group | 서비스 실행 그룹 |
| WorkingDirectory | 실행 작업 디렉터리 |
| ExecStart | 서비스 실행 명령어 |
| Restart | 자동 재시작 정책 |
| RestartSec | 재시작 대기 시간 |
| NoNewPrivileges | 추가 권한 획득 제한 |
| WantedBy | 자동 시작 연결 대상 |

### 5. 주요 오류 및 대응

| 오류 | 의미 | 확인 방법 |
|---|---|---|
| 203/EXEC | 실행 파일 호출 실패 | ExecStart 및 파일 권한 확인 |
| curl error 7 | 서버 연결 실패 | Service 및 Listener 확인 |
| HTTP 404 | 요청 리소스 없음 | URL 및 대상 파일 확인 |

### 6. 서비스 변경 절차

1. 정상 설정 백업
2. Unit 파일 수정
3. systemd-analyze verify
4. systemctl daemon-reload
5. systemctl restart
6. Service 및 Port 확인
7. HTTP 및 데이터 응답 검증

## Day04 - Server Configuration

### 설정 파일 관리

| 명령어 | 설명 |
|---|---|
| cp -p SOURCE DEST | 원본 속성을 가능한 범위에서 보존하여 백업 |
| diff -u FILE1 FILE2 | 설정 파일 변경 사항 비교 |
| sha256sum FILE | SHA256 해시값 계산 |
| sha256sum -c CHECKSUM_FILE | 저장된 해시값을 기준으로 무결성 검증 |
| sudo install -m 644 -o root -g root SOURCE DEST | 권한과 소유자를 지정하여 파일 복사 |

### Systemd 설정 관리

| 명령어 | 설명 |
|---|---|
| systemd-analyze verify UNIT_FILE | 서비스 정의 파일 검증 |
| sudo systemctl daemon-reload | 변경된 서비스 정의 다시 읽기 |
| sudo systemctl restart SERVICE | 서비스 재시작 |
| systemctl show SERVICE -p EnvironmentFiles --no-pager | 환경 설정 파일 정보 조회 |
| systemctl is-active SERVICE | 서비스 실행 상태 확인 |
| systemctl is-enabled SERVICE | 자동 시작 설정 확인 |
| sudo systemctl reset-failed SERVICE | 실패 상태 및 시작 제한 카운터 초기화 |

### 네트워크 및 서비스 검증

| 명령어 | 설명 |
|---|---|
| ss -tln '( sport = :8080 )' | 특정 TCP 포트 수신 대기 확인 |
| ss -tlnp | TCP 수신 대기 포트 및 프로세스 확인 |
| curl -I URL | HTTP 응답 헤더 조회 |
| curl --retry 3 URL | 실패 조건에 따라 최대 3회 재시도 |
| curl --retry-connrefused URL | 연결 거부를 재시도 조건에 포함 |
| curl --retry-delay 1 URL | 재시도 간격 1초 지정 |
| curl --max-time 3 URL | 개별 요청의 최대 실행 시간 3초 지정 |

### 서비스 설정 항목

| 설정 | 설명 |
|---|---|
| EnvironmentFile | 외부 환경 변수 파일 지정 |
| ${PORT} | 환경 변수 참조 |
| WorkingDirectory | 서비스 실행 기준 디렉터리 |
| Type=simple | 메인 프로세스 생성 후 서비스 시작 상태 처리 |
| Restart=on-failure | 비정상 종료 시 자동 재시작 |
| NoNewPrivileges=true | 실행 이후 새로운 권한 획득 제한 |

### 설정 변경 표준 절차

1. 현재 상태 확인
2. 원본 설정 백업
3. 설정 변경
4. 변경 사항 비교
5. 설정 검증
6. 서비스 반영
7. 프로세스, 포트, HTTP 응답 검증
8. 필요 시 롤백

### 장애 코드

| 오류 | 설명 |
|---|---|
| 200/CHDIR | 작업 디렉터리 변경 실패 |
| curl (7) | 서버 연결 실패 |
| Unit not loaded | 해당 서비스가 현재 Systemd에 로드되어 있지 않음 |

서비스 실행 상태와 애플리케이션 준비 상태를 구분하여 판단한다.

## Day05 - Server Logging

### Journalctl 로그 조회

| 명령어 및 옵션 | 설명 |
|---|---|
| journalctl -u SERVICE | 특정 서비스 로그 조회 |
| journalctl -n 10 | 최근 로그 10개 조회 |
| journalctl -b | 현재 부팅 세션 로그 조회 |
| journalctl -f | 실시간 로그 모니터링 |
| journalctl -f -n 0 | 기존 로그를 제외한 신규 로그 실시간 조회 |
| journalctl --since "30 minutes ago" | 최근 30분 로그 조회 |
| journalctl --since TIME --until TIME | 특정 시간 범위 로그 조회 |
| journalctl -p err | Error 이상 중요도 로그 조회 |
| journalctl -o cat | 로그 메시지 중심 출력 |
| journalctl --no-pager | 페이지 단위 출력 비활성화 |
| journalctl --disk-usage | Journal 디스크 사용량 조회 |

### 로그 분석 명령어

| 명령어 | 설명 |
|---|---|
| grep -E PATTERN FILE | 확장 정규표현식 검색 |
| grep -Ei PATTERN FILE | 대소문자를 구분하지 않는 확장 정규표현식 검색 |
| grep -c PATTERN FILE | 조건과 일치하는 행 개수 집계 |
| awk '{print $(NF-1)}' FILE | 마지막에서 두 번째 필드 추출 |
| awk -F '"' '{print $2}' FILE | 큰따옴표 기준 두 번째 필드 추출 |
| sort | 데이터 정렬 |
| sort -nr | 숫자 기준 내림차순 정렬 |
| uniq -c | 연속된 동일 데이터 개수 집계 |
| wc -l FILE | 파일 행 개수 확인 |

### AWK 주요 변수 및 표현식

| 항목 | 설명 |
|---|---|
| NR | 전체 처리 행 개수 |
| NF | 현재 행의 필드 개수 |
| $1 | 첫 번째 필드 |
| $NF | 마지막 필드 |
| $(NF-1) | 마지막에서 두 번째 필드 |
| count++ | 변수 값을 1 증가 |
| END | 전체 데이터 처리 후 실행 |
| printf | 지정된 형식으로 출력 |
| %.1f | 소수점 첫째 자리까지 출력 |
| %% | 퍼센트 기호 출력 |

### 서비스 실행 환경 검증

| 명령어 | 설명 |
|---|---|
| sudo -u USER COMMAND | 지정된 사용자 권한으로 명령어 실행 |
| test -d PATH | 디렉터리 존재 여부 확인 |
| test -x PATH | 실행 또는 디렉터리 탐색 권한 확인 |
| test -r PATH | 읽기 권한 확인 |
| COMMAND1 && COMMAND2 | 첫 번째 명령어 성공 시 두 번째 명령어 실행 |

### Journal Priority

| Level | Name |
|---|---|
| 0 | Emergency |
| 1 | Alert |
| 2 | Critical |
| 3 | Error |
| 4 | Warning |
| 5 | Notice |
| 6 | Informational |
| 7 | Debug |

숫자가 낮을수록 심각도가 높다.

HTTP 상태 코드와 Journal Priority는 서로 다른 기준이다.

### 로그 분석 표준 절차

1. 대상 서비스 확인
2. 장애 발생 시간 범위 확인
3. 서비스 로그 조회
4. 중요도 및 키워드 기반 필터링
5. 오류 메시지 및 발생 횟수 분석
6. 근본 원인 확인
7. 복구 조치 및 정상 동작 검증
8. 장애 대응 보고서 작성

## Day06 - Server Operations Lab

### 데이터 배포 및 검증

| 명령어 | 설명 |
|---|---|
| python3 -m json.tool FILE | JSON 문법 검증 및 형식 정리 |
| curl -fsS URL | HTTP 오류를 실패 처리하고 응답 데이터 조회 |
| curl -sS -o /dev/null -w '%{http_code}\n' URL | HTTP 상태 코드 출력 |
| stat -c '%n %a %U:%G' FILE | 파일명, 권한, 소유자 및 그룹 조회 |
| cmp -s FILE1 FILE2 | 출력 없이 파일 내용 비교 |
| sudo -v | 관리자 인증 정보 검증 및 갱신 |
| bash -n SCRIPT | Bash 스크립트 문법 검증 |

### Bash Script 주요 문법

| 문법 | 설명 |
|---|---|
| function_name() | 함수 정의 |
| local VARIABLE | 함수 내부 지역 변수 선언 |
| $1 | 첫 번째 인수 |
| shift | 인수 위치 이동 |
| "$@" | 전달된 인수를 각각 유지하여 참조 |
| $((VALUE + 1)) | 산술 연산 |
| $? | 직전 명령어 종료 코드 |
| exit 0 | 정상 종료 |
| exit 1 | 비정상 종료 |
| set -o pipefail | 파이프라인 내 명령어 실패 감지 |
| for ITEM in VALUES | 지정된 값에 대한 반복 |
| do / done | 반복문 실행 범위 |

### 로그 및 보고서 분석

| 명령어 | 설명 |
|---|---|
| grep -H PATTERN FILE | 파일명을 포함하여 검색 결과 출력 |
| diff -u FILE1 FILE2 | 파일 간 변경 사항 비교 |
| sha256sum -c CHECKSUM_FILE | 백업 파일 무결성 검증 |

### 서비스 준비 상태 검증

| 옵션 | 설명 |
|---|---|
| --retry 3 | 최대 3회 재시도 |
| --retry-connrefused | 연결 거부 오류 재시도 |
| --retry-delay 1 | 재시도 간격 1초 |
| --max-time 3 | 개별 전송 최대 실행 시간 3초 |

### 장애 유형별 대응

| 증상 | 우선 점검 |
|---|---|
| HTTP 404 | 요청 경로, 파일 존재 여부, 읽기 권한 |
| Connection Refused | 서비스 실행 상태, TCP 수신 대기 |
| JSON 파싱 실패 | 파일 존재 여부, 읽기 권한, JSON 문법 |
| 데이터 불일치 | SHA256 또는 cmp 비교 |
| 반복 실행 실패 | journalctl 로그 및 서비스 설정 |

### 운영 점검 표준 절차

1. Baseline 정상 상태 확인
2. 백업 및 무결성 검증
3. 설정 변경 또는 데이터 배포
4. Health Check 실행
5. 실패 항목 분석
6. 근본 원인 확인
7. 복구 조치
8. 정상 상태 재검증
9. Baseline 보고서 비교
10. 장애 대응 기록 작성
