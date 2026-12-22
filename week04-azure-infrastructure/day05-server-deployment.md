# Week04 Day05 - Azure Server Deployment

## 1. 학습 목표

- Azure Linux VM 기반 웹 서버 구축
- SCP 기반 파일 전송 및 배포
- Nginx 서비스 운영
- SSH Tunnel 기반 원격 웹 접속
- HTTP 응답 및 업무 데이터 검증
- 장애 원인 분석 및 복구

## 2. 실습 환경

| 항목 | 구성 |
|---|---|
| Region | Korea Central |
| VM | vm-inventory-dev |
| VM Size | Standard_B2ls_v2 |
| OS | Ubuntu 24.04 LTS |
| Web Server | Nginx 1.24.0 |
| Service Port | TCP 80 |
| Authentication | SSH Key |
| Remote Access | SSH Local Port Forwarding |
| Local Forwarding Port | 18080 |
| Document Root | /var/www/html/inventory |

## 3. 서비스 배포

Week03에서 제작한 재고관리 HTML 및 JSON 데이터를
기존 Azure VM에 배포하였다.

- index.html
- inventory.json

배포 파일 권한은 644로 설정하였다.

JSON 원본과 배포 파일의 SHA-256 해시값이
일치하는 것을 확인하였다.

## 4. Nginx 서비스 검증

| 항목 | 결과 |
|---|---|
| Service State | active |
| Startup State | enabled |
| Configuration Syntax | PASS |
| TCP 80 | LISTEN |
| HTML HTTP Response | 200 OK |
| JSON HTTP Response | 200 OK |
| Inventory Items | 5 |
| Total Quantity | 650 |

## 5. 네트워크 접근 검증

SSH Local Port Forwarding을 활용하여
로컬 PC에서 Azure VM의 웹 서비스에 접속하였다.

외부 인터넷에 HTTP 80번 포트를 추가 개방하지 않고
SSH 터널을 통해 JSON 데이터를 조회하였다.

## 6. 장애 대응

### 장애 01. 배포 파일 경로 오류

- 현상: cannot stat
- 원인: Azure VM이 아닌 로컬 WSL에서 명령 실행
- 조치: Azure VM 접속 후 배포 재실행
- 결과: 정상 배포 완료

### 장애 02. HTTP 연결 실패

- 현상: Connection refused
- 원인: Azure VM의 Nginx 미설치
- 조치: Nginx 패키지 설치
- 결과: TCP 80 LISTEN 및 HTTP 200 확인

### 오류 검증. HTTP 404

존재하지 않는 파일을 요청하여 HTTP 404 응답을
확인하였다.

Nginx access.log에서 정상 요청과 오류 요청을
구분하여 확인하였다.

## 7. 보안 및 비용 관리

- SSH 세션 정상 종료
- 임시 SSH 허용 규칙 삭제
- Azure VM Deallocate 실행
- 최종 전원 상태 VM deallocated 확인

## 8. 최종 결과

- 핵심 실습 검증: 16/16 PASS
- Azure VM 기반 재고관리 정적 웹 서비스 배포 완료
- HTTP 응답 및 데이터 무결성 검증 완료

## 9. 검증 범위 및 한계

본 실습은 학습용 Azure 환경에서 수행하였다.

HTML 및 JSON 정적 파일 기반 서비스이며
데이터베이스 및 동적 API는 구현하지 않았다.

상용 서버 운영 및 부하 테스트는 수행하지 않았다.

추가 시스템 자원 점검은 Day06에서 수행한다.

## 10. 실습 증빙

- [Deployment Verification](labs/day05/reports/deployment-verification.txt)
- [VM Power State](labs/day05/reports/vm-power-state.txt)
- [Final NSG Rules](labs/day05/reports/nsg-final-rules.txt)
