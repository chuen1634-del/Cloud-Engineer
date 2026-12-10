# Week03 Day07 - Linux Server Operations Review

## 1. 학습 목표

- Linux 서버 운영 기술 종합 복습
- 서비스 및 네트워크 상태 점검
- 서버 설정 관리 및 로그 분석
- 운영 자동화 스크립트 검증
- 장애 유형별 원인 분석 및 복구 판단

## 2. Week03 학습 내용

| Day | Topic | Status |
|---|---|---|
| 01 | Server Architecture | Completed |
| 02 | Package Management | Completed |
| 03 | Systemd & Service | Completed |
| 04 | Server Configuration | Completed |
| 05 | Server Logging | Completed |
| 06 | Server Operations Lab | Completed |
| 07 | Review | Completed |

## 3. 종합 실습 결과

| ID | 검증 항목 | 결과 |
|---|---|---|
| Q1 | 메모리 및 디스크 사용량 조회 | PASS |
| Q2 | Python3 패키지 및 실행 경로 확인 | Partial |
| Q3 | Systemd 서비스 설정 조회 | PASS |
| Q4 | 서비스 상태 및 TCP 포트 확인 | PASS |
| Q5 | HTTP 상태 코드 추출 | PASS |
| Q6 | Error 이상 서비스 로그 조회 | PASS |
| Q7 | Health Check Script 실행 | PASS |
| Q8 | 서비스 정의 변경 절차 판단 | PASS |
| Q9 | 환경 변수 변경 적용 판단 | PASS |
| Q10 | 파일 권한 장애 복구 판단 | PASS |
| Q11 | 애플리케이션 준비 상태 판단 | PASS |
| Q12 | CHDIR 장애 원인 분석 | PASS |
| Q13 | 장애 복구 완료 판단 | PASS |

최초 검증 결과: 12 PASS / 1 Partial

객관식 상황 판단 문제는 6개 모두 정답이다.

## 4. 최종 서버 상태

| 검증 항목 | 결과 |
|---|---|
| Service | active |
| Journald | active |
| TCP Port | 8080 LISTEN |
| HTML Response | HTTP 200 |
| JSON Response | HTTP 200 |
| File Read Permission | PASS |
| JSON Syntax | PASS |
| Inventory Items | 5 |
| Total Quantity | 650 |
| File Integrity | PASS |

## 5. Health Check Script 검증

Git 저장소에 등록한 Health Check Script를 직접 실행하여 정상 동작을 확인하였다.

- PASS: 9
- FAIL: 0
- TOTAL: 9
- RESULT: HEALTHY
- Exit Code: 0

기존 실습 환경에서 Git 저장소에 복사한 스크립트의 실행을 검증하였다. 별도 서버 또는 신규 PC에서의 재현성을 검증한 것은 아니다.

## 6. Week03 장애 대응 경험

| Incident ID | 장애 유형 | 복구 방법 |
|---|---|---|
| SRV-INC-001 | 잘못된 WorkingDirectory | 정상 설정 롤백 |
| SRV-INC-002 | 데이터 파일 누락 | 백업 파일 복원 |
| SRV-INC-003 | 파일 읽기 권한 오류 | 기존 정상 권한 복원 |
| SRV-INC-004 | 서비스 중단 | 서비스 시작 및 준비 상태 검증 |

모든 모의 장애에서 원인 분석 및 정상 복구를 확인하였다.

## 7. 핵심 학습 내용

- 서비스 실행 상태와 애플리케이션 준비 상태는 다르다.
- 서비스 정의 변경 시 daemon-reload 후 서비스를 재시작한다.
- 기존 EnvironmentFile의 값만 변경한 경우 서비스 재시작으로 반영할 수 있다.
- HTTP 404는 파일 누락뿐 아니라 접근 권한 오류로도 발생할 수 있다.
- HTTP 상태 코드와 Journal Priority는 서로 다른 기준이다.
- 자동 재시작은 잘못된 설정 자체를 수정하지 않는다.
- 서비스, 네트워크, 애플리케이션 및 데이터 계층을 종합적으로 검증해야 한다.
- 검증된 백업과 Baseline 보고서를 활용하여 복구 결과를 확인한다.

## 8. 확보한 실습 경험

- Linux 서버 리소스 및 패키지 관리
- Systemd 기반 서비스 구축 및 운영
- 서비스 설정 외부화 및 변경 관리
- 설정 파일 백업 및 롤백
- Journal 로그 수집 및 분석
- HTTP 요청 로그 통계 생성
- Bash 기반 Health Check 자동화
- 모의 서버 장애 대응 및 복구 검증
- Incident Report 및 Runbook 작성

## 9. 추가 학습 필요 사항

- 상황별 명령어 및 옵션의 독립적인 작성 능력 향상
- 실제 클라우드 VM 구축 및 운영 경험 확보
- 클라우드 네트워크 및 보안 설정 학습
- 원격 접속 및 클라우드 환경의 장애 대응
- 운영 자동화 및 모니터링 기술 확장

## 10. Next Step

Week04 - Azure Infrastructure

기존 Linux 및 Network 실습 경험을 클라우드 VM 환경에 적용한다.

Azure VM, Virtual Network, Subnet, Network Security Group 및 SSH를 활용한 인프라 구축과 운영 실습을 진행한다.
