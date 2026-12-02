# Week 01 - Day 04: Linux Log Analysis

## 1. Objective

Linux 환경에서 파일 내용 조회, 실시간 로그 모니터링, 패턴 검색, 데이터 가공, 설정 변경 및 장애 분석을 수행한다.

가상의 재고관리 웹 서비스 로그를 활용하여 서비스 운영 지표를 산출하고 장애 원인 후보 및 후속 대응 방안을 도출한다.

## 2. Lab Environment

| Component | Specification |
|---|---|
| Host OS | Windows |
| Linux Distribution | Ubuntu 24.04 LTS |
| Virtualization | WSL2 |
| Filesystem | ext4 |
| Lab Directory | ~/linux-labs/day04-log-analysis/server |
| Lab Period | 2026-11-30 ~ 2026-12-01 |
| Data Type | Synthetic Web Server Logs |
| Version Control | Git / GitHub |

## 3. Lab 01 - File Content Inspection

### Commands

- cat, cat -n
- less, more
- head, tail
- wc -l
- Heredoc
- Pipe

### Verified Results

| Item | Result |
|---|---|
| Access Log | 20 lines |
| Error Log | 10 lines |
| head -n 5 | First 5 records |
| tail -n 5 | Last 5 records |
| head and tail pipeline | Records 6-10 |

가상의 웹 서버 로그를 Heredoc으로 생성하고 파일의 전체 내용, 줄 번호 및 특정 범위를 조회하였다.

less와 more의 개별 실행 결과는 직접 확인되지 않았다.

## 4. Lab 02 - Real-time Log Monitoring

### Lab Commands

- tail -f
- tail -F
- tail -n 0 -f
- ls -li
- echo and append redirection
- mv and touch

### Log Rotation Results

| File | Inode | Lines |
|---|---:|---:|
| live-error.log.1 | 12757 | 14 |
| live-error.log.2 | 12777 | 1 |
| live-error.log | 12829 | 1 |

원본 Error Log를 복사하여 실시간 모니터링용 로그를 생성하고 파일 이름 변경 및 재생성 방식의 로그 로테이션을 실습하였다.

최종 파일 구조와 서로 다른 Inode 번호를 확인하였다.

tail -f와 tail -F의 실시간 추적 화면은 별도 증빙이 확보되지 않았으므로 최종 파일 상태 검증과 구분한다.

실제 logrotate 서비스의 자동화 설정은 수행하지 않았다.

## 5. Lab 03 - Pattern Search

### Commands

- grep
- grep -n
- grep -i
- grep -c
- grep -v
- grep -E
- grep -F
- grep -A, -B, -C

### Verified Results

| Item | Count |
|---|---:|
| ERROR | 4 |
| WARN | 3 |
| INFO | 3 |
| ERROR or WARN | 7 |
| Database-related ERROR | 2 |
| Simple string search: 500 | 4 |
| Exact HTTP 500 search | 3 |
| HTTP 2xx | 13 |
| HTTP 4xx | 3 |
| HTTP 5xx | 4 |

단순 문자열 검색 시 응답 시간 1500ms가 검색 결과에 포함되었다.

정규표현식으로 HTTP 상태 코드 필드를 검색하여 오탐을 제거하였다.

### Generated Files

- reports/error-events.log
- reports/http-5xx.log
- reports/inventory-errors.log

분석 결과 파일이 존재하지 않는 오류가 발생하였으며 결과 파일 생성 후 정상 조회를 검증하였다.

Troubleshooting: TS-007.

grep의 일부 개별 옵션은 실습 안내에 포함되었으나 실행 결과가 별도로 확보되지 않았다.

## 6. Lab 04 - File and Directory Search

### Lab Commands

- find -type
- find -name
- find -iname
- find -maxdepth
- find -size
- find -mtime
- find -mmin
- find -printf
- find -exec
- grep -Hn

find와 grep을 조합하여 현재 로그 및 로테이션된 로그에서 Database connection timeout 메시지를 검색하였다.

### Verified Results

| Item | Count |
|---|---:|
| Database search matches | 5 |
| Original error log matches | 2 |
| Rotated log matches | 3 |
| Duplicate records | 2 |

Generated File: reports/database-search.log.

파일 크기, 검색 깊이 및 수정 시간 등의 개별 검색 결과는 별도 증빙이 확보되지 않았다.

## 7. Lab 05 - Data Processing and Statistics

### Commands

- cut
- sort
- uniq
- awk
- printf

### HTTP Status Summary

| Status | Count |
|---|---:|
| 200 | 12 |
| 201 | 1 |
| 403 | 1 |
| 404 | 2 |
| 500 | 3 |
| 503 | 1 |
| Total | 20 |

### Service Metrics

| Metric | Result |
|---|---:|
| Total Requests | 20 |
| Successful Requests | 13 |
| Client Errors | 3 |
| Server Errors | 4 |
| Success Rate | 65.00% |
| Server Error Rate | 20.00% |
| Average Latency | 295.50 ms |
| 2xx Average Latency | 138.08 ms |
| 5xx Average Latency | 1012.50 ms |
| Inventory API Requests | 4 |
| Inventory API Errors | 3 |
| Inventory API Error Rate | 75.00% |

### Data Deduplication

Database 오류 검색 결과에서 파일 경로와 줄 번호를 제거하고 동일한 로그를 중복 제거하였다.

5개의 검색 결과 중 3개의 고유 기록을 확인하였다.

### Generated Files

- reports/http-status-summary.txt
- reports/api-request-summary.txt
- reports/ip-request-summary.txt
- reports/database-unique-errors.txt
- reports/analysis-summary.txt

uniq -d 및 uniq -u 등의 개별 결과는 별도 증빙이 확보되지 않았다.

## 8. Lab 06 - Configuration Editing and Log Masking

### Lab Commands

- nano
- sed
- sed -i
- sed -i.bak
- sed -e
- sed -E
- diff -u
- sha256sum
- Process Substitution

### Configuration Changes

| Setting | Before | After |
|---|---|---|
| APP_ENV | development | production |
| APP_PORT | 8080 | 8081 |
| LOG_LEVEL | DEBUG | INFO |
| DB_TIMEOUT | 30 | 60 |
| MAX_CONNECTIONS | 100 | 200 |

최초 설정과 중간 백업, 최종 설정의 차이를 검증하였다.

개별 편집 명령어의 실행 과정은 최종 파일 상태를 통해 간접 확인하였다.

### Masking Verification

| Item | Result |
|---|---|
| Source Log | 20 lines |
| Masked Log | 20 lines |
| Masked Records | 20 |
| Original IP Pattern Search | Exit Status 1 |
| Non-IP Field Comparison | Exit Status 0 |
| SHA-256 Comparison | Different |

가상 IP 주소를 마스킹하고 나머지 데이터 필드가 변경되지 않았음을 검증하였다.

마스킹 범위는 실습용 192.0.2.x 주소 대역으로 제한된다.

### Generated Files

- config/app.conf
- backup/app.conf.original
- backup/app.conf.before-timeout
- reports/access-masked.log
- reports/config-changes.diff

## 9. Lab 07 - Incident Analysis

### Incident ID

LAB-INC-001

### Impact Analysis

| Endpoint | Requests | 5xx Errors | Error Rate |
|---|---:|---:|---:|
| /api/inventory | 4 | 3 | 75.00% |
| /api/orders | 2 | 1 | 50.00% |
| Other Endpoints | 14 | 0 | 0.00% |

### Incident Timeline

| Time | HTTP | Event |
|---|---|---|
| 09:02:12 | 500 | Database connection timeout |
| 09:02:18 | 500 | Database connection timeout |
| 09:04:05 | 503 | Upstream service unavailable |
| 09:06:03 | 200 | Database connection restored |

Observed Interval: 3 minutes 51 seconds.

실제 서비스 중단 시간 또는 MTTR로 확정하지 않는다.

### Key Findings

- 전체 서버 오류 중 75%가 재고관리 API에서 발생하였다.
- 서버 오류 응답의 평균 응답 시간은 성공 응답 대비 약 7.3배 길었다.
- 500ms 이상 소요된 요청 4건은 모두 HTTP 5xx 응답이었다.
- 데이터베이스 연결 문제를 주요 원인 후보로 선정하였다.
- 실제 근본 원인은 확인되지 않았다.

### Data Integrity

| File | Verification |
|---|---|
| logs/access.log | OK |
| logs/error.log | OK |
| Exit Status | 0 |

Part 7의 분석 시작 시점에 저장한 기준 해시와 분석 종료 후 파일이 일치하였다.

### Generated Files

- reports/source-checksums.sha256
- reports/api-error-rate.txt
- reports/incident-timeline.txt
- reports/slow-requests.log
- reports/incident-report.md

## 10. Troubleshooting

| ID | Issue | Status |
|---|---|---|
| TS-007 | Missing analysis output files | Resolved |

분석 결과 파일 부재를 확인하고 grep 및 출력 리다이렉션으로 파일을 생성하였다.

생성된 분석 결과 파일 3개와 총 11줄을 확인하였다.

파일 생성이 최초에 누락된 구체적인 원인은 확인되지 않았다.

## 11. Reproducibility

가상 실습 데이터와 분석 결과를 선별하여 Git 저장소에 보존하는 구조를 사용한다.

- labs/day04/sample-data: 실습 환경 스냅샷
- labs/day04/setup.sh: 실습 파일 복원
- labs/day04/verify.sh: 복원 결과 검증
- labs/day04/checksums.sha256: 실습 파일 무결성 기준

복원은 기존 실습 파일의 내용을 재현하는 방식이며 최초 실습의 Inode 번호 및 실행 이력을 재현하는 것은 아니다.

## 12. Scope and Limitations

- 실제 웹 서버 및 데이터베이스가 아닌 가상의 로그 데이터를 사용하였다.
- 실제 서비스 장애 및 복구 작업은 수행하지 않았다.
- 로그의 시간적 일치만으로 장애 원인을 확정하지 않았다.
- 설정 파일 변경 작업은 장애 복구와 별개의 학습 실습이다.
- 소규모 샘플 데이터로 실제 SLA를 평가하지 않는다.
- 개별 실행 증빙이 없는 명령어는 최종 결과 검증과 구분한다.
- 실제 업무 데이터 및 회사 시스템 식별 정보는 공개 대상에서 제외한다.

## 13. Key Learnings

- Linux 명령어 기반 로그 조회 및 검색
- 실시간 로그 모니터링과 파일 로테이션 개념
- 정규표현식을 이용한 데이터 필터링
- 중복 데이터 제거 및 통계 집계
- awk 기반 운영 지표 계산
- 설정 파일 변경 및 백업 관리
- 로그 마스킹과 데이터 무결성 검증
- 장애 영향 범위 및 원인 후보 분석
- 재현 가능한 실습 환경 관리

**Technical Lab Status: Completed**

**Incident Root Cause: Unconfirmed**
