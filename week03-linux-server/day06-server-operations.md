# Week03 Day06 - Server Operations Lab

## 1. 학습 목표

- Linux 서버 운영 환경 및 기준 상태 점검
- 정적 재고 데이터 배포 및 무결성 검증
- Bash 기반 서버 상태 점검 자동화
- 서비스, 네트워크, 애플리케이션 상태 검증
- 장애 유형별 원인 분석 및 복구
- 운영 매뉴얼 및 장애 대응 보고서 작성

## 2. 실습 환경

- OS: Ubuntu / WSL2
- Service: inventory-lab.service
- Application: Python HTTP Server
- WorkingDirectory: /opt/inventory-lab
- Bind Address: 127.0.0.1
- Port: 8080
- Service User: labops
- Service Group: laboperators
- Automatic Startup: disabled

## 3. 서버 운영 환경 점검

- Systemd 서비스 및 Journald 상태 확인
- TCP 포트 수신 대기 확인
- HTTP 응답 확인
- 서비스 실행 계정의 디렉터리 및 파일 접근 권한 확인
- CPU, 메모리, 디스크 및 시스템 가동 상태 조회

## 4. 재고 데이터 배포

기존 Git 저장소에 등록된 inventory.json 파일을 서버에 배포하였다.

- JSON 문법 검증
- 파일 소유자 및 그룹 설정
- 파일 권한 644 적용
- 원본과 배포 파일의 SHA256 비교
- HTTP 기반 데이터 조회 검증

| 항목 | 배포 전 | 배포 후 |
|---|---|---|
| HTML 응답 | HTTP 200 | HTTP 200 |
| JSON 응답 | HTTP 404 | HTTP 200 |
| 서비스 상태 | active | active |

서비스 재시작 없이 정적 파일 배포를 통해 데이터 제공 기능을 추가하였다.

### 재고 데이터 검증

| Product ID | Quantity |
|---|---:|
| P001 | 100 |
| P002 | 200 |
| P003 | 150 |
| P004 | 80 |
| P005 | 120 |
| Total | 650 |

## 5. 서버 상태 점검 자동화

Bash Script를 활용하여 9개 항목을 종합적으로 점검하는 health-check.sh를 작성하였다.

### 점검 항목

1. 재고관리 서비스 실행 상태
2. Journald 실행 상태
3. TCP 8080 수신 대기
4. HTML HTTP 200 응답
5. JSON HTTP 200 응답
6. 서비스 계정의 JSON 파일 읽기 권한
7. JSON 문법 검증
8. 재고 품목 수 및 총수량 검증
9. 원본과 배포 파일의 내용 일치 여부

### 종료 코드

| Exit Code | Result |
|---|---|
| 0 | HEALTHY |
| 1 | UNHEALTHY |

점검 실패 항목이 하나라도 존재하면 UNHEALTHY 상태를 반환하도록 구성하였다.

## 6. 장애 대응 실습

| Incident ID | 장애 유형 | 주요 증상 | 복구 방법 |
|---|---|---|---|
| SRV-INC-002 | 파일 누락 | JSON HTTP 404 | 백업 파일 복원 |
| SRV-INC-003 | 파일 권한 오류 | JSON HTTP 404 | 정상 권한 644 복원 |
| SRV-INC-004 | 서비스 중단 | TCP 연결 실패 | 서비스 시작 |

### 장애 탐지 결과

| 점검 항목 | Normal | INC-002 | INC-003 | INC-004 |
|---|---|---|---|---|
| Service running | PASS | PASS | PASS | FAIL |
| Journald running | PASS | PASS | PASS | PASS |
| TCP port 8080 | PASS | PASS | PASS | FAIL |
| HTML HTTP 200 | PASS | PASS | PASS | FAIL |
| JSON HTTP 200 | PASS | FAIL | FAIL | FAIL |
| Inventory file readable | PASS | FAIL | FAIL | PASS |
| JSON syntax | PASS | FAIL | FAIL | PASS |
| Inventory data | PASS | FAIL | FAIL | FAIL |
| File integrity | PASS | FAIL | FAIL | PASS |

### 전체 실습 결과

| Scenario | PASS | FAIL | Exit Code |
|---|---:|---:|---:|
| Baseline | 9 | 0 | 0 |
| Incident 002 | 4 | 5 | 1 |
| Recovery 002 | 9 | 0 | 0 |
| Incident 003 | 4 | 5 | 1 |
| Recovery 003 | 9 | 0 | 0 |
| Incident 004 | 4 | 5 | 1 |
| Recovery 004 | 9 | 0 | 0 |
| Final | 9 | 0 | 0 |

## 7. 최종 복구 검증

- 세 가지 장애 모두 정상 탐지
- 세 가지 장애 모두 정상 복구
- 모든 복구 보고서와 Baseline 보고서 일치
- 최종 Health Check 9/9 PASS
- 백업 파일 무결성 정상
- HTML 및 JSON 파일 권한 644 유지
- TCP 8080 LISTEN
- 서비스 active 및 자동 시작 disabled 유지

## 8. 독립 실습 결과

- 서비스 상태 조회: PASS
- 파일 권한 조회: PASS
- HTTP 상태 코드 추출: 출력 재확인 필요
- 파일 무결성 비교: PASS
- HTTP 404 장애 판단: PASS
- 파일 권한 복구 판단: PASS
- 서비스 시작 직후 연결 실패 판단: 오답 및 해설 학습
- Health Check 종료 코드 판단: PASS

최초 독립 실습 검증 결과는 8개 항목 중 6개 성공이다.

## 9. 핵심 학습 내용

- 서비스 실행 상태만으로 전체 시스템의 정상 여부를 판단할 수 없다.
- 동일한 HTTP 404 증상도 파일 누락 또는 권한 오류 등 서로 다른 원인으로 발생할 수 있다.
- 서비스 시작 직후 애플리케이션 준비 시간이 필요할 수 있다.
- Health Check를 통해 장애를 탐지하고 별도의 진단 절차로 근본 원인을 분석한다.
- 백업, 복구 및 기준 상태 비교를 통해 복구 결과를 검증한다.
- 종료 코드를 활용하여 정상 및 비정상 상태를 자동화 시스템에서 구분할 수 있다.

## 10. 실습 범위 및 한계

- 로컬 테스트 서버를 대상으로 수행한 실습이다.
- 실제 데이터베이스나 동적 재고관리 API는 포함하지 않는다.
- 상태 점검 스크립트는 수동 실행 방식이며 자동 알림과 자동 복구 기능은 포함하지 않는다.
- 재고 품목 수 5개 및 총수량 650은 고정된 실습 데이터 기준이다.
- 기존 실습 환경에서 검증하였으며 별도 PC에서의 재현성은 아직 검증하지 않았다.

## 11. 실습 산출물

- [Health Check Script](labs/day06/scripts/health-check.sh)
- [Health Check Reports](labs/day06/reports/)
- [Incident Report](labs/day06/incident-report.md)
- [Server Operations Runbook](labs/day06/runbook.md)

