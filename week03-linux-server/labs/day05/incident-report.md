# Incident Report - SRV-INC-001

## 1. 장애 개요

| 항목 | 내용 |
|---|---|
| Incident ID | SRV-INC-001 |
| Incident Type | Configuration Error |
| Target Service | inventory-lab.service |
| Environment | Ubuntu / WSL2 Lab |
| Status | Resolved |
| Root Cause | Invalid WorkingDirectory |

본 장애는 Day04 실습에서 의도적으로 발생시킨 장애이며 Day05에서 기존 로그를 기반으로 상세 분석하였다.

## 2. 장애 증상

- 서비스 실행 실패
- TCP 8080 LISTEN 상태 미확인
- HTTP Connection Refused
- 자동 재시작 반복

## 3. 주요 오류 메시지

- Changing to the requested working directory failed: No such file or directory
- Main process exited, code=exited, status=200/CHDIR
- Failed with result 'exit-code'
- Scheduled restart job

## 4. 근본 원인 분석 (Root Cause Analysis)

서비스 설정 파일의 WorkingDirectory가 존재하지 않는 경로로 변경되었다.

Systemd가 지정된 작업 디렉터리로 이동하지 못하면서 Python HTTP Server 실행에 실패하였다.

Restart=on-failure 설정에 따라 자동 재시작이 수행되었지만 잘못된 설정이 유지되어 동일한 장애가 반복되었다.

## 5. 장애 타임라인

| 경과 시간 | 이벤트 |
|---|---|
| 0초 | 최초 CHDIR 오류 발생 |
| 3~26초 | 자동 재시작 8회 및 반복 실패 |
| 26초 | 서비스 수동 중지 |
| 38초 | 원본 설정 기반 서비스 시작 |
| 41초 | HTTP 200 응답 확인 |

최초 오류부터 정상 HTTP 응답을 확인하기까지 관측된 시간은 41초이다. 정확한 서비스 중단 시간이나 평균 복구 시간(MTTR)을 의미하지 않는다.

## 6. 정량적 장애 분석

| Metric | Result |
|---|---:|
| Initial Failure | 1 |
| Automatic Restart | 8 |
| Total Execution Failure | 9 |
| Error Priority Messages | 9 |
| Observed Recovery Interval | 41 sec |

## 7. 복구 조치

1. 실패한 서비스 및 자동 재시작 중단
2. 원본 백업 파일 무결성 확인
3. 정상 서비스 설정 파일 복원
4. Systemd 서비스 정의 갱신
5. 서비스 시작
6. 서비스 실행 상태 확인
7. TCP 8080 LISTEN 확인
8. HTTP 200 응답 확인

## 8. 복구 결과

| 검증 항목 | 결과 |
|---|---|
| 설정 파일 원본 비교 | PASS |
| 서비스 실행 상태 | active |
| 자동 시작 설정 | disabled |
| TCP Port | 8080 LISTEN |
| HTTP Response | 200 OK |
| Backup Integrity | OK |

## 9. 재발 방지 대책

- 설정 변경 전 원본 파일 백업
- 설정 변경 사항 비교 및 검증
- WorkingDirectory 존재 여부 확인
- 서비스 실행 계정의 디렉터리 탐색 권한 확인
- 서비스 실행 계정의 파일 읽기 권한 확인
- 설정 적용 후 서비스, 포트 및 HTTP 응답 검증
- 반복적인 자동 재시작 발생 시 로그를 기반으로 근본 원인 분석

## 10. Lessons Learned

- 서비스 설정 문법 검증만으로 실제 실행 성공을 보장할 수 없다.
- 자동 재시작은 설정 오류를 자동으로 해결하지 않는다.
- 장애 횟수와 로그 메시지 개수를 구분해야 한다.
- 검증된 백업을 활용한 롤백 절차가 필요하다.
- 로그 분석을 통해 장애 발생부터 복구까지의 과정을 재구성할 수 있다.

