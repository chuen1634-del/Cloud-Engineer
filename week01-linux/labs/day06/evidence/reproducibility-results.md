# Day 06 - Linux 실습 환경 재현성 검증

## 01. 검증 목적

기존 Git 저장소의 애플리케이션 코드, 설정 파일,
가상 재고 데이터 및 ACL 기준 정보를 이용하여
독립적인 Linux 실습 환경을 구성하였다.

기존 실행 환경을 복사하는 방식이 아니라
기준 데이터를 기반으로 새로운 환경을 구성하고
실제 애플리케이션 실행 결과를 검증하였다.

## 02. 검증 환경

| 항목 | 구성 |
|---|---|
| 운영 환경 | Ubuntu 24.04 LTS / WSL2 |
| 환경 구성 방식 | Bash Script |
| 환경 구성 도구 | setup.sh |
| 환경 검증 도구 | verify.sh |
| 상태 점검 도구 | health-check.sh v1.0 |
| 권한 관리 | Linux Permission / ACL |
| 무결성 검사 | SHA-256 |
| 실습 사용자 | labdev, labops, labaudit |

기존에 구성한 가상 실습 사용자와 그룹을
재사용하였다.

새로운 PC에 대한 초기 설치 및 사용자 생성은
이번 검증 범위에 포함하지 않았다.

## 03. 환경 구성 방식

```text
Git Repository
       |
       v
Baseline Files
       |
       v
setup.sh
       |
       v
Isolated Replay Lab
       |
       v
verify.sh
       |
       +-- Access Permission
       +-- Application Execution
       +-- File Integrity
       +-- ACL Comparison
       +-- Data Validation
       +-- Integrated Health Check
       |
       v
Reproducibility Verification
```

mktemp를 활용하여 실행할 때마다 고유한
독립 실습 디렉터리를 생성하도록 구성하였다.

기존 실습 환경을 덮어쓰지 않으며 과거
애플리케이션 로그를 복사하지 않는다.

## 04. Setup Script 검증 결과

| 검증 항목 | 실제 결과 |
|---|---|
| Bash 문법 검사 | Exit 0 |
| 실행 권한 검사 | Exit 0 |
| 필수 명령어 | 17/17 |
| 필수 기준 데이터 | 6/6 |
| 실습 사용자 | 3/3 |
| 실습 그룹 | 4/4 |
| 기본 그룹 검사 | PASS |
| 공유 그룹 검사 | PASS |
| 기준 경로 검사 | PASS |
| 초기 SHA-256 검사 | 3/3 |
| ACL 복원 | PASS |
| ACL 기준 비교 | PASS |
| 복원 이후 SHA-256 검사 | 3/3 |
| 애플리케이션 사전 검사 | PASS |
| 초기 로그 | 0줄 |
| 생성 파일 | 7개 |
| 생성 디렉터리 | 7개 |

### 실제 실행 결과 요약

```text
Setup Result: PASS
Application Execution: NOT RUN
Reproducibility Verification: PENDING
Setup Exit Code: 0
Evidence Save Exit Code: 0
```

환경 구성 성공 이후 별도의 Verification
Script를 활용하여 실제 실행을 검증하였다.

## 05. 파일 소유권 및 ACL 복원

| 파일 | Owner | Group | Mode |
|---|---|---|---|
| inventory-app.sh | labdev | labdevelopers | 750 |
| server.conf | labops | laboperators | 640 |
| inventory.csv | labops | laboperators | 640 |
| application.log | labops | labshared | 640 |

기존 ACL Baseline을 이용하여 소유권과
접근 권한을 복원하였다.

복원 이후 getfacl 결과를 기존 기준 정보와
비교하여 동일한 접근 권한 정책이 적용되었음을
확인하였다.

## 06. 사용자별 실제 접근 권한 검증

| 파일 | labdev | labops | labaudit |
|---|---|---|---|
| inventory-app.sh | rwx | r-x | --- |
| server.conf | r-- | rw- | --- |
| inventory.csv | r-- | rw- | --- |
| application.log | r-- | rw- | r-- |

3개 사용자와 4개 파일을 대상으로 읽기,
쓰기 및 실행 권한을 각각 검사하였다.

총 36개 접근 권한 검사 결과가 예상 정책과
일치하였다.

| 검증 항목 | 결과 |
|---|---|
| 예상 접근 허용 | 15 |
| 실제 접근 허용 | 15 |
| 예상 접근 거부 | 21 |
| 실제 접근 거부 | 21 |
| 전체 검증 | 36/36 PASS |

### 권한 검사 종료 상태 구분

| 종료 상태 | 내부 판정 |
|---|---|
| 0 | ALLOW |
| 3 | DENY |
| 기타 | ERROR |

권한 거부와 sudo 인증 실패 등의 명령어
실행 오류를 구분하도록 구성하였다.

Exit 3은 본 Verification Script에서 정의한
검증 규칙이며 Linux의 공통 규칙은 아니다.

## 07. 실제 애플리케이션 실행

신규 환경의 초기 로그가 비어 있는 상태에서
운영 실습 계정으로 애플리케이션을 직접
실행하였다.

기준 데이터는 품목 5개, 재고 합계 650개이다.

| 검증 항목 | 실제 결과 |
|---|---|
| 실행 종료 상태 | Exit 0 |
| 시작 로그 | 1개 |
| Heartbeat | 12개 |
| 정상 재고 집계 | 12개 |
| 실행 완료 | 1개 |
| ERROR 로그 | 0개 |
| 전체 로그 | 14개 |

### 로그 내용 요약

아래 내용은 실제 생성 로그에서 시간 및 PID
정보를 제외하여 정리한 공개용 요약이다.

```text
INFO Application started
INFO Heartbeat=1 TotalQuantity=650
INFO Heartbeat=2 TotalQuantity=650
INFO Heartbeat=3 TotalQuantity=650
INFO Heartbeat=4 TotalQuantity=650
INFO Heartbeat=5 TotalQuantity=650
INFO Heartbeat=6 TotalQuantity=650
INFO Heartbeat=7 TotalQuantity=650
INFO Heartbeat=8 TotalQuantity=650
INFO Heartbeat=9 TotalQuantity=650
INFO Heartbeat=10 TotalQuantity=650
INFO Heartbeat=11 TotalQuantity=650
INFO Heartbeat=12 TotalQuantity=650
INFO Application completed
```

시작과 완료 로그의 실제 PID 일치 여부도
Health Check 기능을 통해 검증하였다.

## 08. Health Check v1.0 재현 검증

| 검사 모드 | PASS | WARN | FAIL | Exit |
|---|---:|---:|---:|---:|
| File Health Check | 12 | 0 | 0 | 0 |
| Data Health Check | 8 | 0 | 0 | 0 |
| Integrated Health Check | 24 | 0 | 0 | 0 |

통합 검사에서는 별도의 sleep 테스트
프로세스를 생성하여 프로세스 상태 검사를
수행하였다.

재고관리 애플리케이션은 유한 실행 방식이며
실시간 서비스 가용성을 검사한 것은 아니다.

실제 시스템 리소스 측정값과 PID는
공개 자료에서 제외하였다.

## 09. 최종 재현성 검증 결과

| 검증 영역 | 성공 | 전체 |
|---|---:|---:|
| 실행 전 환경 검증 | 4 | 4 |
| 사용자별 접근 권한 | 36 | 36 |
| 애플리케이션 실행 및 로그 | 2 | 2 |
| Health Check 검증 | 3 | 3 |
| 실행 후 무결성 및 ACL | 2 | 2 |
| 합계 | 47 | 47 |

### 실제 최종 출력

```text
=== REPRODUCIBILITY SUMMARY ===
Total Verification Checks: 47
Passed Verification Checks: 47
Failed Verification Checks: 0
Reproducibility Verification: PASS
Verification Exit Code: 0
Evidence Save Exit Code: 0
```

Health Check 내부의 세부 검사 개수는
외부 Verification Script 집계에서
중복 합산하지 않았다.

## 10. 기존 실습 환경 보존 검증

| 실습 환경 | 기존 로그 | 검증 이후 로그 |
|---|---:|---:|
| Original Lab | 59 | 59 |
| Incident Lab | 98 | 98 |
| Health Check Lab | 126 | 126 |
| Replay Lab | 0 | 14 |

기존 원본 파일 3개에 대한 SHA-256
무결성 검사도 정상적으로 완료하였다.

Incident Lab 로그와 Health Check Lab의
최초 98개 로그를 비교하여 기존 기록이
보존되었음을 확인하였다.

| 검증 항목 | 결과 |
|---|---|
| Original Integrity Exit Code | 0 |
| Historical Log Comparison Exit Code | 0 |
| 현재 Shell 백그라운드 Job | 없음 |
| 기존 실습 파일 | 51개 |
| 기존 실습 디렉터리 | 10개 |
| 신규 실습 파일 | 7개 |
| 신규 실습 디렉터리 | 7개 |

## 11. 원본 증빙 관리

로컬 실습 환경에 다음 증빙을 보존하였다.

- reproducible-setup-test.txt
- reproducible-verification-test.txt

본 문서는 실제 실행 결과를 기반으로
정리한 공개용 검증 요약이다.

원본 Terminal 출력, 실제 시스템 정보,
실제 PID 및 고유한 임시 디렉터리 경로는
공개 저장 대상에서 제외한다.

## 12. 검증 범위 및 한계

- 기존 WSL2 환경에서 재현성 검증을 수행하였다.
- 기존 가상 실습 사용자와 그룹을 재사용하였다.
- 저장소 Working Directory의 파일을 사용하였다.
- Git Staging 파일만을 이용한 재현은 별도 검증한다.
- 새로운 PC에서의 최초 설치는 아직 미검증이다.
- 신규 환경에서는 정상 실행 경로를 검증하였다.
- 5개 장애 시나리오 전체를 신규 환경에서
  다시 재현한 것은 아니다.
- 실제 상용 서비스 운영 및 가용성 검증은 아니다.
- verify.sh는 초기 로그가 비어 있는 환경을
  대상으로 수행하는 검증 스크립트이다.

## 13. 검증 결론

기존 저장소에 포함된 코드와 기준 데이터를
이용하여 독립적인 Linux 실습 환경을 구성하였다.

파일 무결성, 소유권, ACL 및 사용자별
실제 접근 권한을 복원하고 검증하였다.

신규 환경에서 애플리케이션을 실제 실행하여
정상적인 업무 데이터 처리 결과와 로그를
생성하였다.

Health Check v1.0을 활용한 정상 통합 검사
24/24 및 환경 재현성 검증 47/47을 완료하였다.
## 신규 PC 환경 재현성 검증 (Cross-machine Reproducibility)

- 검증일: 2026-12-08
- 검증 목적: 기존 실습 환경의 신규 PC 이식성 및 재현성 확인
- 운영 환경: Windows / WSL2 / Ubuntu 24.04 LTS
- 기준 저장소 Commit: 58b53b5
- 검증 대상: Week 01 Day 06 Integrated Lab
- Health Check Version: 1.0

### 환경 구성

- 신규 PC에 Ubuntu 및 필수 패키지 설치
- GitHub 저장소 Clone 및 기존 학습 자료 복원
- 실습용 사용자 3개 및 그룹 4개 생성
- 사용자별 그룹 소속 및 비밀번호 잠금 상태 검증
- 기존 setup.sh 및 verify.sh 수정 없이 실행
- 독립적인 임시 실습 디렉터리 생성

### 검증 결과

| 검증 항목 | 결과 |
|---|---|
| 필수 명령어 검증 | 13/13 PASS |
| 스크립트 문법 검증 | 4/4 PASS |
| 실행 전 기준 환경 검증 | 4/4 PASS |
| 접근 권한 검증 | 36/36 PASS |
| 접근 허용 정책 | 15/15 PASS |
| 접근 거부 정책 | 21/21 PASS |
| Application 로그 | 14줄 |
| Inventory 품목 수 | 5개 |
| Inventory 총수량 | 650 |
| File Health Check | 12/12 PASS |
| Data Health Check | 8/8 PASS |
| Integrated Health Check | 24/24 PASS |
| 실행 후 파일 무결성 및 ACL | PASS |
| 최종 재현성 검증 | 47/47 PASS |

### 최종 결과

```text
Total Verification Checks: 47
Passed Verification Checks: 47
Failed Verification Checks: 0
Reproducibility Verification: PASS
```

### 결론 및 검증 범위

기존 PC에서 개발한 자동 구성 및 검증 스크립트를 수정하지 않고 신규 PC에서 동일한 실습 환경을 재현하였다.

파일 무결성, 사용자별 접근 권한, ACL, 애플리케이션 실행, 데이터 및 시스템 상태 검증을 모두 통과하였다.

필수 패키지 설치와 사용자 및 그룹 생성은 사전 수동 구성으로 진행하였다. 이번 검증은 WSL2 기반 실습 환경을 대상으로 하며 실제 운영 서버의 재현성을 보장하지 않는다.

통합 Health Check의 프로세스 검증은 별도의 테스트 프로세스를 대상으로 수행하였다.
