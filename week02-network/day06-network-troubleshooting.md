# Day 06 - Network Troubleshooting

## 1. 학습 목표

네트워크 장애 발생 시 적절한 명령어를 선택하고
장애 원인 분석, 복구 및 정상화 검증을 수행한다.

## 2. 장애 대응 절차

1. 장애 현상 파악
2. 장애 영역 구분
3. 명령어를 통한 원인 분석
4. 장애 원인에 맞는 조치
5. 정상화 검증

## 3. 장애 유형별 확인 방법

| 장애 유형 | 주요 명령어 |
|---|---|
| Network Interface | ip link show |
| IP 설정 | ip addr show |
| Routing | ip route get |
| DNS | dig, getent |
| Process | pgrep -af |
| TCP Port | ss -tln |
| HTTP | curl |
| 파일 및 리소스 | ls -l |

## 4. 테스트 환경

- Ubuntu / WSL2
- Python HTTP Server
- Loopback: 127.0.0.1
- TCP Port: 8080, 9090
- 정적 테스트 웹 페이지

## 5. 장애 시나리오

| 장애 ID | 장애 유형 | 결과 |
|---|---|---|
| NET-INC-001 | 웹 서버 중단 | 결과 미확인 |
| NET-INC-002 | 잘못된 Port 접속 | 결과 미확인 |
| NET-INC-003 | DNS 이름 해석 실패 | 결과 미확인 |
| NET-INC-004 | HTTP 404 | 복구 검증 완료 |

## 6. NET-INC-004 상세 장애 분석

### 장애 현상

inventory.html 요청 시 HTTP 404 발생.

### 원인 분석

```bash
curl -I http://127.0.0.1:8080/inventory.html
ss -tln | grep ":8080"
ls -l ~/network-labs/day06-troubleshooting/server
```

- TCP 8080 Port: LISTEN
- HTTP 응답: 404
- 요청한 파일: 미존재

서버와의 통신은 가능하지만 요청한 리소스가
존재하지 않는 것이 원인이었다.

### 장애 복구

```bash
echo "Inventory List - Total Quantity: 650" > ~/network-labs/day06-troubleshooting/server/inventory.html
```

### 정상화 검증

```bash
curl -I http://127.0.0.1:8080/inventory.html
curl http://127.0.0.1:8080/inventory.html
```

- HTTP Status: 200 OK
- 응답 내용: Inventory List - Total Quantity: 650
- 장애 복구: PASS

## 7. 독립 실습

- 9090 Port 웹 서버 실행: PASS
- 프로세스 조회: PASS
- TCP LISTEN 확인: PASS
- 기본 페이지 HTTP 200 확인: PASS
- HTTP 404 장애 원인 판단: PASS
- 테스트 서버 종료: PASS

## 8. 명령어 사용법 보완

- 서로 다른 명령어는 개별적으로 실행한다.
- curl -I: HTTP HEAD 요청
- curl -i: 응답 헤더 및 본문 조회
- 명령어 입력 오류와 실제 네트워크 장애를 구분한다.

## 9. 실무 활용 및 검증 범위

오류 메시지에 따라 장애 영역을 구분하고
실행 결과를 근거로 장애 원인을 분석하였다.

재고 페이지는 정적 테스트 데이터이며 실제
재고관리 시스템 및 Database와 연결되지 않았다.

실제 네트워크 설정과 방화벽은 변경하지 않았다.
실제 내부 IP, 계정 및 Hostname은 공개하지 않는다.

## 10. 다음 학습

Day 07 - Network 핵심 복습 및 독립 실습
