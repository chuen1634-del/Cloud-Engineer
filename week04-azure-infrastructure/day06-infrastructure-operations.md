# Week04 Day06 - Azure Infrastructure Operations

## 1. 학습 목표

- Azure VM 운영 상태 확인
- Nginx 서비스 장애 탐지 및 복구
- Health Check Script 기반 운영 점검 자동화
- 실습 결과 및 장애 복구 증빙 관리

## 2. 실습 환경

| 항목 | 구성 |
|---|---|
| Region | Korea Central |
| Resource Group | rg-cloud-lab-dev |
| Virtual Machine | vm-inventory-dev |
| OS | Ubuntu 24.04 LTS |
| Web Server | Nginx |
| Service Port | TCP 80 |
| Authentication | SSH Key |

## 3. Health Check Script

다음 6개 항목을 자동 점검하도록 구성하였다.

- Nginx Service
- TCP Port 80
- HTML HTTP 200
- JSON HTTP 200
- Inventory Data: 5 items / 650
- File Integrity

## 4. 운영 장애 재현

Azure VM이 실행 중인 상태에서 Nginx 서비스를
의도적으로 중단하였다.

- VM 상태: Running
- Nginx 상태: inactive
- TCP 80 LISTEN: 없음
- HTTP 응답: 연결 실패
- 파일 무결성: 정상 유지

systemctl, ss, journalctl 명령어를 활용하여
서비스 중단 원인을 확인하였다.

## 5. 장애 복구

systemctl start nginx 명령어로 서비스를 복구하였다.

| 구분 | PASS | FAIL |
|---|---:|---:|
| 최초 정상 상태 | 6 | 0 |
| 장애 발생 | 1 | 5 |
| 복구 이후 | 6 | 0 |

최초 정상 상태와 복구 이후의 검사 출력 내용이
동일한 것을 확인하였다.

## 6. 스크립트 문법 오류 및 개선

최초 실행 시 unexpected end of file 오류가
발생하였다.

원인은 Bash 조건문 종료 구문인 fi가 fio로
입력된 것이었다.

최초 실행에서는 개별 검사 결과가 출력되었지만
스크립트 전체 종료 코드는 2였다.

원본 오류 스크립트를 보존한 후 문법을 수정하였다.

- 수정 전 문법 검사: FAIL
- 수정 후 문법 검사: PASS
- Syntax Exit Code: 0

수정된 스크립트의 실제 정상 및 장애 종료 코드는
Day07에서 재검증한다.

## 7. 보안 및 비용 관리

- SCP를 통해 실습 파일 및 보고서 전송
- 임시 SSH 허용 규칙 삭제
- VM 할당 해제 완료
- 최종 상태: VM deallocated

## 8. 실습 결과 및 한계

Azure VM의 Nginx 장애 탐지 및 복구에 성공하였다.

실제 클라우드 환경에서 서비스 상태, 포트,
HTTP 응답 및 업무 데이터의 상태를 구분하여
확인하였다.

스크립트 문법 수정은 완료하였으며 최종 실행 검증과
시스템 자원 점검은 Day07에서 보완한다.

본 실습은 학습용 환경에서 수행한 가상 장애 대응이다.

## 9. 실습 증빙

- [Health Check Script](labs/day06/scripts/health-check.sh)
- [Baseline Result](labs/day06/reports/baseline-health.txt)
- [Incident Result](labs/day06/reports/incident-health.txt)
- [Recovery Result](labs/day06/reports/recovery-health.txt)
- [First Failure Script](labs/day06/reports/health-check-first-failure.txt)
