# Week 03 - Day 03. Systemd & Service

## 1. 학습 목표

- systemd 기반 서비스 구축
- Service Unit 파일 구성
- 서비스 실행 사용자 및 권한 관리
- Service Lifecycle 관리
- 서비스 로그 기반 장애 분석
- 설정 백업, 복구 및 정상화 검증

## 2. 실습 환경

- OS: Ubuntu 24.04 LTS
- Environment: WSL2
- Service Manager: systemd
- Application: Python HTTP Server

## 3. 서비스 구성

| 항목 | 설정 |
|---|---|
| Service | inventory-lab.service |
| 실행 사용자 | labops |
| 실행 그룹 | laboperators |
| Bind Address | 127.0.0.1 |
| Port | 8080 |
| Working Directory | /opt/inventory-lab |
| Unit File | /etc/systemd/system/inventory-lab.service |
| Restart Policy | on-failure |
| Restart Interval | 3초 |

정적 HTML 및 JSON 데이터를 제공하는 테스트용 웹 서비스이다.
실제 데이터베이스 및 재고관리 업무 기능은 포함하지 않는다.

## 4. 접근 권한 구성

| 대상 | 소유자 | 그룹 | 권한 |
|---|---|---|---|
| /opt/inventory-lab | root | laboperators | 750 |
| index.html | root | laboperators | 640 |
| inventory.json | root | laboperators | 640 |

- labops 계정의 데이터 읽기: 허용
- labops 계정의 데이터 쓰기: 거부
- 최소 권한 원칙 적용

## 5. Service Unit 구성 및 검증

```bash
sudo systemd-analyze verify /etc/systemd/system/inventory-lab.service
sudo systemctl daemon-reload
sudo systemctl start inventory-lab
systemctl status inventory-lab --no-pager
```

결과: 서비스 실행 성공

## 6. 서비스 동작 검증

```bash
systemctl show inventory-lab -p MainPID -p User -p Group
pgrep -af "http.server 8080"
sudo ss -ltnp 'sport = :8080'
curl -I http://127.0.0.1:8080/
curl -fsS http://127.0.0.1:8080/inventory.json | jq .
curl -fsS http://127.0.0.1:8080/inventory.json | jq '[.inventory[].quantity] | add'
```

| 검증 항목 | 결과 |
|---|---|
| Service State | active |
| 실행 사용자 | labops |
| TCP Listener | 127.0.0.1:8080 |
| HTTP Response | 200 OK |
| Inventory Record Count | 5 |
| Inventory Total Quantity | 650 |

## 7. Service Lifecycle

```bash
sudo systemctl stop inventory-lab
sudo systemctl start inventory-lab
sudo systemctl restart inventory-lab
sudo systemctl enable inventory-lab
sudo systemctl disable inventory-lab
```

| 작업 | 검증 결과 |
|---|---|
| stop | 서비스 종료 및 HTTP 연결 실패 |
| start | 서비스 실행 및 HTTP 응답 복구 |
| restart | PID 변경 및 HTTP 200 |
| enable | 자동 시작 심볼릭 링크 생성 |
| disable | 자동 시작 심볼릭 링크 제거 |

disable 이후에도 현재 서비스는 active 상태를 유지하였다.

서비스 실행 상태와 자동 시작 설정은 별개임을 확인하였다.

## 8. 장애 대응

- Incident ID: SRV-INC-001
- 장애 유형: 잘못된 ExecStart 실행 경로
- 오류 코드: 203/EXEC
- 장애 원인: 존재하지 않는 실행 파일 지정
- 복구 방법: 백업 Unit 파일 복원
- 검증 결과: 서비스 및 HTTP 정상화

상세 장애 대응 기록:
[SRV-INC-001](labs/day03/incident-analysis.md)

## 9. 독립 실습

| 문제 | 결과 |
|---|---|
| Q1. 서비스 실행 사용자 | PASS |
| Q2. 자동 재시작 정책 | PASS |
| Q3. 서비스 로그 조회 | 수정 후 PASS |
| Q4. HTTP 기반 JSON 조회 | 수정 후 PASS |
| Q5. disable 상태 해석 | PASS |
| Q6. 설정 변경 및 검증 순서 | 오답 후 교정 |

최초 최종 제출 답변 기준: 5/6

Q6 교정:

Unit 파일 수정 -> daemon-reload -> restart -> HTTP 검증

## 10. 실습 종료

```bash
sudo systemctl stop inventory-lab
sudo systemctl disable inventory-lab
systemctl is-active inventory-lab
systemctl is-enabled inventory-lab
ss -ltn 'sport = :8080'
```

최종 결과:

- Service: inactive
- Unit File State: disabled
- TCP 8080 Listener: 없음
- Unit 파일 및 테스트 데이터 유지

## 11. 학습 결과 및 검증 범위

- systemd 기반 서비스 구축 및 운영
- 사용자 및 그룹 기반 접근 제어
- Service Lifecycle 관리
- 장애 로그 분석 및 원인 파악
- 설정 백업 및 SHA-256 무결성 검증
- Service, Port, HTTP 및 데이터 기반 복구 검증

자동 재시작 정책은 설정하였으나 실제 비정상 종료에
따른 자동 재시작 테스트는 수행하지 않았다.

WSL2 재부팅에 따른 자동 시작 검증은 수행하지 않았다.

실습 결과: PASS
