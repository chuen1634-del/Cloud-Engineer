# Health Check Script v1.0 - 기술 사용 가이드

## 01. 개요

Health Check Script는 Linux 기반 가상 재고관리
환경의 운영 상태를 자동으로 점검하기 위해 개발한
Bash 기반 상태 점검 도구이다.

시스템 리소스, 프로세스, 파일 무결성, 접근 권한,
업무 데이터 및 애플리케이션 로그를 검사하고
종합 상태를 PASS, WARN, FAIL로 반환한다.

본 스크립트는 장애 탐지 및 상태 검증 도구이며
자동 장애 복구 기능은 제공하지 않는다.

## 02. 실행 환경 및 사전 요구사항

| 항목 | 요구사항 |
|---|---|
| 운영 환경 | Linux / Ubuntu 24.04 LTS |
| 검증 환경 | WSL2 |
| Shell | Bash |
| 필수 도구 | procps, coreutils, awk, grep, acl, diffutils |
| 관리자 권한 | sudo |
| 운영 실습 계정 | labops |
| 업무 데이터 | 가상 재고관리 CSV |
| 기준 정보 | SHA-256 및 ACL Baseline |

파일, 권한 및 업무 데이터 검사에는 별도로 구성된
Day 06 실습 환경과 운영 계정이 필요하다.

저장소를 Clone하는 것만으로 전체 기능이 실행되는
것은 아니며 사전에 실습 환경을 구성해야 한다.

## 03. 스크립트 구성

| 파일 | 역할 |
|---|---|
| health-check.sh | 시스템 상태 점검 |
| health-check-regression.sh | 기능 및 증빙 회귀 검증 |
| health-check-v0.1.sh | 최초 상태 판정 기능 백업 |
| health-check-v0.2.sh | 리소스 점검 기능 백업 |
| health-check-v0.3.sh | 프로세스 점검 기능 백업 |
| health-check-v0.4.sh | 파일 및 권한 점검 기능 백업 |
| health-check-v0.5.sh | 데이터 및 로그 점검 기능 백업 |

v0.1에는 VERSION 변수가 정의되어 있지 않다.
v0.2부터 VERSION 변수를 사용하여 버전을 관리한다.

## 04. Health Check 아키텍처

```text
health-check.sh
        |
        +-- System Resource Check
        |     +-- CPU
        |     +-- Memory
        |     +-- Disk
        |
        +-- Process State Check
        |     +-- PID
        |     +-- Process State
        |
        +-- File and Permission Check
        |     +-- SHA-256
        |     +-- ACL
        |     +-- Configuration
        |     +-- Access Permission
        |
        +-- Data and Log Check
        |     +-- CSV Structure
        |     +-- Inventory Quantity
        |     +-- Latest Execution Log
        |
        +-- Result Aggregation
              +-- PASS : Exit 0
              +-- WARN : Exit 2
              +-- FAIL : Exit 1
```

각 검사 기능은 독립적인 함수로 구성하였다.

통합 검사에서는 기존 함수를 재사용하며
최종 결과를 하나의 Summary로 집계한다.

## 05. 실행 모드

| 실행 옵션 | 기능 | 정상 검사 개수 |
|---|---|---:|
| --test-pass | 기본 PASS 판정 테스트 | 1 |
| --test-warn | 기본 WARN 판정 테스트 | 2 |
| --test-fail | 기본 FAIL 판정 테스트 | 3 |
| --test-thresholds | 리소스 임계값 판정 테스트 | 7 |
| --test-process-states | 프로세스 상태 판정 테스트 | 9 |
| --resources | CPU, Memory, Disk 검사 | 3 |
| --process PID | 지정 PID 상태 검사 | 1 |
| --files TARGET_DIRECTORY | 파일 및 권한 검사 | 12 |
| --data TARGET_DIRECTORY | 업무 데이터 및 로그 검사 | 8 |
| --all TARGET_DIRECTORY PID | 전체 통합 검사 | 24 |

테스트 옵션은 의도적으로 WARN 및 FAIL 결과를
발생시켜 상태 판정 기능을 검증한다.

따라서 테스트 모드에서 Exit 1 또는 Exit 2가
발생하는 것이 반드시 테스트 실패를 의미하지 않는다.

## 06. 실행 방법

다음 명령어는 실습 환경 구성이 완료된 이후
Day 06 서버 루트 디렉터리에서 실행하는 예시이다.

TARGET 변수에는 실제로 구성된 실습 서버 경로를
지정해야 한다.

### 6.1 Bash 문법 검사

```bash
bash -n scripts/health-check.sh
```

스크립트 실행 전 Bash 문법 오류를 검사한다.

단, Bash 문법 검사만으로 내부 AWK 표현식이나
실행 시점의 모든 오류를 검출할 수는 없다.

### 6.2 기본 기능 검사

```bash
./scripts/health-check.sh --test-pass
echo "$?"

./scripts/health-check.sh --test-warn
echo "$?"

./scripts/health-check.sh --test-fail
echo "$?"
```

예상 종료 상태는 각각 0, 2, 1이다.

### 6.3 시스템 리소스 검사

```bash
./scripts/health-check.sh --resources
```

CPU, Memory 및 Disk 사용률을 확인한다.

### 6.4 프로세스 상태 검사

```bash
./scripts/health-check.sh --process "$TEST_PID"
```

TEST_PID에는 검사하려는 프로세스의 PID를 지정한다.

PID를 기반으로 실행 상태를 조회하지만 해당 PID가
특정 애플리케이션의 프로세스인지까지 보장하지 않는다.

### 6.5 파일 및 접근 권한 검사

```bash
sudo -v

./scripts/health-check.sh --files "$TARGET"
```

파일 무결성, ACL, 설정값 및 운영 계정의 실제
접근 가능 여부를 확인한다.

### 6.6 업무 데이터 및 로그 검사

```bash
sudo -v

./scripts/health-check.sh --data "$TARGET"
```

CSV 구조, 재고 수량 및 최근 애플리케이션 실행
결과를 확인한다.

### 6.7 전체 통합 검사

```bash
sudo -v

./scripts/health-check.sh --all "$TARGET" "$TEST_PID"
```

모든 검사 기능을 순차적으로 실행한다.

정상 환경에서는 총 24개 검사 결과가 집계된다.

## 07. 시스템 리소스 검사 기준

| 사용률 | 판정 |
|---|---|
| 0~79% | PASS |
| 80~89% | WARN |
| 90~100% | FAIL |
| 유효하지 않은 측정값 | FAIL |

CPU 사용률은 일정 간격의 CPU 시간 변화량을
기반으로 계산한다.

Memory 사용률은 전체 메모리와 가용 메모리를
기준으로 계산한다.

Disk 사용률은 스크립트가 위치한 실습 기본 경로의
파일시스템 사용률을 기준으로 확인한다.

임계값은 학습 목적으로 정의한 기준이며
실제 운영 환경에서는 서비스 특성에 맞게 조정해야 한다.

## 08. 프로세스 상태 검사 기준

| State | 의미 | 판정 |
|---|---|---|
| R | Running 또는 Runnable | PASS |
| S | Interruptible Sleep | PASS |
| I | Idle | PASS |
| D | Uninterruptible Sleep | WARN |
| T / t | Stopped 또는 Traced | FAIL |
| Z | Zombie | FAIL |
| X / x | Dead | FAIL |
| Not Found | 프로세스 부재 또는 조회 불가 | WARN |
| Unknown | 알 수 없는 상태 | FAIL |

프로세스 부재를 WARN으로 처리하는 것은
본 실습에서 정의한 검사 정책이다.

실제 운영 환경의 필수 서비스는 프로세스 부재를
FAIL 또는 Critical로 처리할 수 있다.

## 09. 파일 및 접근 권한 검사

| No. | 검사 항목 | 정상 기준 |
|---|---|---|
| 01 | Target Directory | 유효한 실습 경로 |
| 02 | Source Integrity | SHA-256 기준 일치 |
| 03 | ACL and Ownership | ACL Baseline 일치 |
| 04 | Application Shebang | 정상 인터프리터 선언 |
| 05 | Application Syntax | Bash 문법 정상 |
| 06 | Heartbeat Interval | 1~60초 |
| 07 | Operator Account | labops 실행 가능 |
| 08 | Application Read | 읽기 가능 |
| 09 | Application Execute | 실행 가능 |
| 10 | Configuration Read | 읽기 가능 |
| 11 | Inventory Read | 읽기 가능 |
| 12 | Log Write | 쓰기 가능 |

권한 검사는 파일의 숫자 권한만 확인하지 않고
운영 실습 계정으로 실제 접근 가능 여부를 검사한다.

## 10. 업무 데이터 및 로그 검사

| No. | 검사 항목 | 정상 기준 |
|---|---|---|
| 01 | Target Directory | 유효한 실습 경로 |
| 02 | Inventory CSV Header | 지정 헤더 일치 |
| 03 | Inventory Field Structure | 필드 3개 |
| 04 | Inventory Item IDs | 공백 없는 고유 품번 |
| 05 | Inventory Quantity Format | 음이 아닌 정수 형식 |
| 06 | Inventory Record Count | 5개 |
| 07 | Inventory Total Quantity | 650개 |
| 08 | Latest Application Execution | 최근 실행 정상 |

### 10.1 CSV 기준 구조

```csv
ITEM_ID,ITEM_NAME,QUANTITY
P001,Sample Part A,100
P002,Sample Part B,200
P003,Sample Part C,150
P004,Sample Part D,80
P005,Sample Part E,120
```

본 검사는 단순한 쉼표 구분 데이터에 한정된다.

인용부호 내부의 쉼표 등 복잡한 CSV 구조를
지원하는 범용 CSV Parser는 아니다.

### 10.2 최근 실행 로그 검증

최근 14개 로그를 대상으로 다음 내용을 검사한다.

- 애플리케이션 시작 로그 1개
- 순서가 일치하는 Heartbeat 로그 12개
- 모든 Heartbeat의 재고 합계 650개
- 애플리케이션 완료 로그 1개
- 시작 및 완료 로그의 PID 일치
- 해당 14개 로그 내 ERROR 기록 없음

과거 장애 로그는 삭제하지 않는다.

최근 실행 결과가 정상이어도 현재 애플리케이션이
실행 중이거나 서비스 요청에 응답할 수 있다는
의미는 아니다.

## 11. 종료 상태 및 결과 해석

| 상태 | Exit Code | 의미 |
|---|---:|---|
| PASS | 0 | 모든 수행 검사 정상 |
| WARN | 2 | FAIL 없이 경고 존재 |
| FAIL | 1 | 하나 이상의 실패 발생 |

FAIL은 WARN보다 우선적으로 적용된다.

### 11.1 정상 통합 검사 예시

```text
=== HEALTH CHECK SUMMARY ===
PASS: 24
WARN: 0
FAIL: 0
TOTAL: 24
Overall Status: PASS
```

### 11.2 프로세스 부재 예시

```text
=== HEALTH CHECK SUMMARY ===
PASS: 23
WARN: 1
FAIL: 0
TOTAL: 24
Overall Status: WARN
```

### 11.3 복합 장애 예시

```text
=== HEALTH CHECK SUMMARY ===
PASS: 15
WARN: 1
FAIL: 3
TOTAL: 19
Overall Status: FAIL
```

업무 데이터 파일을 읽을 수 없는 경우에는
여러 세부 검사가 하나의 읽기 실패로 대체된다.

따라서 검사 결과 개수는 장애 조건에 따라 달라진다.

## 12. 검증 및 회귀 테스트

health-check-regression.sh는 현재 Health Check 기능,
버전별 백업 및 기존 검증 증빙을 검사한다.

실행 전 두 개의 실습 환경이 구성되어 있어야 한다.

```bash
sudo -v

./scripts/health-check-regression.sh "$HC_LAB" "$INC_LAB"
```

HC_LAB은 자동 탐지 검증 환경이며
INC_LAB은 기존 장애 대응 검증 환경이다.

| 검증 영역 | 검증 개수 |
|---|---:|
| 기능 및 원본 무결성 | 12 |
| 백업 문법 및 버전 | 10 |
| 장애 자동 탐지 증빙 | 5 |
| 통합 테스트 증빙 | 4 |
| 합계 | 31 |

기존 증빙 파일이 필요한 검사이므로 새로 구성한
환경에서는 관련 장애 검증 증빙도 확보해야 한다.

### 12.1 최종 검증 결과

```text
=== FINAL REGRESSION SUMMARY ===
Total Verification Checks: 31
Passed Verification Checks: 31
Failed Verification Checks: 0
V1.0 Final Regression: PASS
```

위 결과는 기존 WSL2 실습 환경에서 실제로 확인한
회귀 테스트 결과이다.

31개 항목 전체가 신규 장애 재현 테스트인 것은
아니며 기능 검사와 증빙 확인이 함께 포함된다.

## 13. 주요 장애 탐지 기능

| 장애 ID | 장애 내용 | 주요 탐지 기능 |
|---|---|---|
| LAB-INC-007 | 비정상 설정값 | Integrity / Heartbeat |
| LAB-INC-008 | 데이터 읽기 권한 부족 | ACL / Read Access |
| LAB-INC-009 | 로그 쓰기 권한 부족 | ACL / Write Access |
| LAB-INC-010 | 실행 권한 부족 | ACL / Execute Access |
| LAB-INC-011 | 비정상 재고 수량 | Data Validation / Log Check |

모든 시나리오의 장애 탐지 및 복구 검증을
기존 실습 환경에서 완료하였다.

## 14. 주요 오류 대응

| 현상 | 확인 방법 |
|---|---|
| sudo 인증 실패 | sudo -v 및 sudo -n true |
| 실습 경로 오류 | 대상 환경 변수 및 디렉터리 확인 |
| SHA-256 불일치 | 기준 파일과 현재 파일 비교 |
| ACL 불일치 | getfacl 결과 비교 |
| Application Syntax 실패 | Bash 문법 검사 |
| Inventory Data Unreadable | 운영 계정 읽기 권한 검사 |
| Latest Execution 실패 | 최근 14개 로그 분석 |
| Legacy 버전 검사 실패 | 해당 버전의 실제 구조 확인 |

장애 발생 시 원인을 확인한 후 필요한 복구 작업을
수행하고 다시 상태 점검을 실행한다.

## 15. 기술적 한계

- WSL2 기반의 학습용 상태 점검 도구이다.
- 실습용 경로 및 운영 계정 구조에 의존한다.
- 리소스 임계값은 학습 목적의 고정 기준이다.
- CPU 사용률은 짧은 측정 구간을 기준으로 한다.
- PID 기반 검사는 서비스 동일성을 보장하지 않는다.
- CSV 데이터 구조 및 기준 합계가 고정되어 있다.
- 로그 검사는 최근 실행 결과에 한정된다.
- 로그의 시간 유효성 및 실시간 서비스 응답은
  검사하지 않는다.
- 자동 장애 복구 및 알림 기능은 제공하지 않는다.
- 새로운 PC에서의 전체 환경 재현은 아직 미검증이다.

## 16. 보안 유의사항

관리자 권한은 필요한 검사에 한정하여 사용한다.

실제 PC의 사용자 계정, Hostname, 내부 IP,
시스템 리소스 측정 원본 및 인증 정보는 공개하지 않는다.

가상 데이터와 실습 결과를 실제 고객 환경의
운영 실적으로 표현하지 않는다.

실습 환경의 기준 파일과 로그는 별도로 보존하고
실제 운영 서버에서 장애 재현 명령어를 실행하지 않는다.
