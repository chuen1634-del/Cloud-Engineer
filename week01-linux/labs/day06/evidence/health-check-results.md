# Day 06 - Health Check Script 검증 결과

## 01. 검증 개요

Linux 기반 가상 재고관리 환경을 대상으로
Health Check Script v0.1부터 v1.0까지 단계적으로
개발하고 기능별 검증 및 통합 테스트를 수행하였다.

본 문서는 실제 실습 결과를 기반으로 작성한
공개용 기술 검증 요약본이다.

원본 Terminal 출력 및 실제 시스템 리소스 정보는
로컬 실습 환경에 별도로 보존한다.

## 02. 버전별 검증 결과

| 버전 | 검증 기능 | 결과 |
|---|---|---|
| v0.1 | 기본 PASS, WARN, FAIL 판정 | PASS |
| v0.2 | CPU, Memory, Disk 검사 | PASS |
| v0.3 | 프로세스 상태 판정 | PASS |
| v0.4 | 파일, 설정, 권한 및 무결성 검사 | PASS |
| v0.5 | 업무 데이터 및 최근 실행 로그 검사 | PASS |
| v1.0 | 전체 기능 통합 검사 | PASS |

## 03. 시스템 리소스 임계값 검증

| 테스트 입력 | 예상 판정 | 실제 판정 |
|---|---|---|
| 0% | PASS | PASS |
| 79% | PASS | PASS |
| 80% | WARN | WARN |
| 89% | WARN | WARN |
| 90% | FAIL | FAIL |
| 100% | FAIL | FAIL |
| INVALID | FAIL | FAIL |

전체 7개 판정 결과가 예상 기준과 일치하였다.

### 실제 결과 요약

```text
PASS: 2
WARN: 2
FAIL: 3
TOTAL: 7
Overall Status: FAIL
```

임계값 테스트에서 FAIL은 의도된 결과이다.

실제 PC의 리소스 측정값은 공개하지 않는다.

## 04. 프로세스 상태 검증

| 입력 상태 | 예상 판정 | 실제 판정 |
|---|---|---|
| R | PASS | PASS |
| S | PASS | PASS |
| D | WARN | WARN |
| T | FAIL | FAIL |
| t | FAIL | FAIL |
| Z | FAIL | FAIL |
| X | FAIL | FAIL |
| I | PASS | PASS |
| UNKNOWN | FAIL | FAIL |

전체 9개 상태 판정이 예상 기준과 일치하였다.

### 실제 결과 요약

```text
PASS: 3
WARN: 1
FAIL: 5
TOTAL: 9
Overall Status: FAIL
```

상태 코드별 판정 테스트와 별도로 실제 테스트용
sleep 프로세스를 생성하여 종료, 정지 및 실행 재개
상태를 검증하였다.

모든 상태 코드를 실제 프로세스로 재현한 것은 아니다.

## 05. 파일 및 접근 권한 검사

정상 실습 환경에서 파일 및 접근 권한 검사
12개 항목이 모두 통과하였다.

```text
PASS: 12
WARN: 0
FAIL: 0
TOTAL: 12
Overall Status: PASS
```

주요 검증 영역은 다음과 같다.

- SHA-256 파일 무결성
- ACL 및 파일 소유권
- Bash Shebang 및 문법
- Heartbeat 설정값
- 운영 계정 사용 가능 여부
- 실제 파일 읽기, 쓰기 및 실행 접근 권한

## 06. 업무 데이터 및 로그 검사

정상 실습 환경에서 업무 데이터 및 로그 검사
8개 항목이 모두 통과하였다.

```text
PASS: 8
WARN: 0
FAIL: 0
TOTAL: 8
Overall Status: PASS
```

정상 기준은 가상 품목 5개, 총 재고 수량 650개이다.

최근 실행 로그의 시작, Heartbeat 12개 및
완료 기록을 검사하였다.

## 07. 장애 자동 탐지 검증

| 장애 ID | 주요 장애 원인 | 탐지 결과 | 복구 결과 |
|---|---|---|---|
| LAB-INC-007 | Heartbeat 설정값 오류 | PASS | PASS |
| LAB-INC-008 | 데이터 읽기 권한 제거 | PASS | PASS |
| LAB-INC-009 | 로그 쓰기 권한 제거 | PASS | PASS |
| LAB-INC-010 | ACL Mask 실행 권한 제한 | PASS | PASS |
| LAB-INC-011 | 비정상 재고 수량 | PASS | PASS |

총 5개 장애 시나리오의 자동 탐지 및 복구 검증을
완료하였다.

자동 탐지는 Health Check Script가 수행하며,
장애 복구는 별도의 실습 절차로 수행하였다.

### 7.1 LAB-INC-007~010 검증

| 구분 | PASS | WARN | FAIL | Exit |
|---|---:|---:|---:|---:|
| 정상 기준 | 12 | 0 | 0 | 0 |
| 장애 상태 | 10 | 0 | 2 | 1 |
| 복구 이후 | 12 | 0 | 0 | 0 |

4개 장애 시나리오에서 동일한 검사 집계 구조를
확인하였다.

### 7.2 LAB-INC-011 Silent Failure 검증

정상 데이터의 특정 품목 수량을 INVALID 문자열로
변경하여 업무 집계 오류를 재현하였다.

| 검증 항목 | 실제 결과 |
|---|---|
| 정상 재고 합계 | 650 |
| 비정상 재고 합계 | 500 |
| 집계 누락 수량 | 150 |
| 기준 대비 집계 오차 | 23.08% |
| 비정상 애플리케이션 Exit Code | 0 |
| 비정상 실행 Heartbeat | 12개 |
| 해당 실행의 ERROR 로그 | 0개 |

애플리케이션은 정상 종료하였지만 실제 재고 집계
결과는 정상 기준과 일치하지 않았다.

### 단계별 검증 결과

| 단계 | PASS | WARN | FAIL | Exit |
|---|---:|---:|---:|---:|
| 정상 기준 | 8 | 0 | 0 | 0 |
| 데이터 오류 발생 | 6 | 0 | 2 | 1 |
| 비정상 실행 이후 | 5 | 0 | 3 | 1 |
| 데이터만 복구 | 7 | 0 | 1 | 1 |
| 정상 재실행 이후 | 8 | 0 | 0 | 0 |

### 최종 실행 결과

```text
Pre-execution Detection Exit Code: 1
Pre-execution Detection: PASS
Abnormal Application Exit Code: 0
Invalid Quantity Heartbeats: 12
Application Error Logs: 0
Post-execution Detection Exit Code: 1
Post-execution Detection: PASS
Data-only Recovery Exit Code: 1
Data-only Recovery Detection: PASS
Recovery Application Exit Code: 0
Final Data Health Check Exit Code: 0
Final File Health Check Exit Code: 0
LAB-INC-011 Automated Detection: PASS
```

업무 데이터 복원과 실제 처리 결과의 정상화를
구분하여 검사해야 함을 확인하였다.

## 08. v1.0 통합 검사 결과

### 8.1 정상 통합 검사

```text
PASS: 24
WARN: 0
FAIL: 0
TOTAL: 24
Overall Status: PASS
Integrated Health Check Exit Code: 0
Integrated Health Check Verification: PASS
```

### 8.2 WARN 및 FAIL 통합 검증

| 테스트 ID | 조건 | PASS | WARN | FAIL | Exit |
|---|---|---:|---:|---:|---:|
| HC-TEST-001 | 프로세스 부재 | 23 | 1 | 0 | 2 |
| HC-TEST-002 | 프로세스 일시 정지 | 23 | 0 | 1 | 1 |
| HC-TEST-002 | 프로세스 실행 재개 | 24 | 0 | 0 | 0 |
| HC-TEST-003 | 프로세스 부재 및 읽기 권한 장애 | 15 | 1 | 3 | 1 |

### 8.3 복합 장애 단계별 검증

| 단계 | PASS | WARN | FAIL | TOTAL | Exit |
|---|---:|---:|---:|---:|---:|
| 정상 기준 | 24 | 0 | 0 | 24 | 0 |
| 복합 장애 | 15 | 1 | 3 | 19 | 1 |
| 데이터 권한 복구 | 23 | 1 | 0 | 24 | 2 |
| 테스트 프로세스 재생성 | 24 | 0 | 0 | 24 | 0 |

WARN과 FAIL이 동시에 존재하는 경우 FAIL이
우선 적용됨을 확인하였다.

장애 조건에 따라 수행 가능한 세부 검사 개수가
달라질 수 있다.

### 통합 테스트 완료 결과

```text
HC-TEST-001 Integrated WARN: PASS
HC-TEST-002 Integrated FAIL: PASS
HC-TEST-003 Combined Failure: PASS
```

## 09. 최종 회귀 테스트

### 9.1 최초 검증 실패

```text
Total Verification Checks: 31
Passed Verification Checks: 30
Failed Verification Checks: 1
V1.0 Final Regression: FAIL
```

최초 버전인 v0.1에 VERSION 변수가 없었으나
회귀 테스트에서는 모든 버전에 동일한 버전 선언
조건을 적용하여 검증 오류가 발생하였다.

### 9.2 개선 내용

- v0.1 원본 백업 유지
- Legacy 버전 전용 구조 검사 추가
- v0.1 기본 PASS, WARN, FAIL 기능 검증
- 독립 회귀 테스트 스크립트 구성
- 최초 회귀 테스트 실패 증빙 보존

### 9.3 최종 검증 결과

| 검증 영역 | 성공 | 전체 |
|---|---:|---:|
| 기능 및 원본 무결성 | 12 | 12 |
| 백업 문법 및 버전 | 10 | 10 |
| 장애 자동 탐지 증빙 | 5 | 5 |
| 통합 테스트 증빙 | 4 | 4 |
| 합계 | 31 | 31 |

```text
Total Verification Checks: 31
Passed Verification Checks: 31
Failed Verification Checks: 0
V1.0 Final Regression: PASS
Verification Exit Code: 0
Evidence Save Exit Code: 0
```

회귀 테스트에는 실제 기능 재실행과 기존 증빙
확인이 함께 포함된다.

## 10. 기존 환경 및 로그 보존

| 실습 환경 | 최종 로그 개수 |
|---|---:|
| Original Lab | 59 |
| Incident Lab | 98 |
| Health Check Lab | 126 |

### Health Check Lab 로그 분석

| 항목 | 결과 |
|---|---:|
| 전체 로그 | 126 |
| Heartbeat | 108 |
| 정상 재고 집계 | 84 |
| 비정상 재고 집계 | 24 |
| 애플리케이션 완료 | 9 |
| ERROR 로그 | 0 |

기존 장애 대응 로그 98개와 자동 탐지 환경의
최초 98개 로그가 일치함을 확인하였다.

```text
Original Integrity Exit Code: 0
Historical Log Comparison Exit Code: 0
```

## 11. 원본 증빙 관리

로컬 실습 환경에는 다음 원본 증빙을 보존한다.

- health-check-inc007-test.txt
- health-check-inc008-test.txt
- health-check-inc009-test.txt
- health-check-inc010-test.txt
- health-check-inc011-test.txt
- health-check-inc011-auth-failure.txt
- health-check-v1.0-normal-test.txt
- health-check-v1.0-warn-test.txt
- health-check-v1.0-fail-test.txt
- health-check-v1.0-combined-test.txt
- health-check-v1.0-regression-first-failure.txt
- health-check-v1.0-regression.txt

본 문서는 해당 원본의 검증 결과를 선별하여
정리한 공개용 요약본이다.

## 12. 검증 결론 및 한계

- Health Check Script v1.0 개발 및 검증 완료
- 정상 통합 검사 24/24
- 장애 자동 탐지 및 복구 검증 5/5
- 최종 회귀 검증 31/31
- 원본 파일 및 기존 로그 보존 검증 완료
- 최초 실패 증빙 및 개발 버전 보존

본 결과는 기존 WSL2 실습 환경에서 확인하였다.

실제 상용 서비스 가용성, 자동 장애 복구,
지속적인 모니터링 및 새로운 PC에서의 환경
재현까지 검증한 것은 아니다.
