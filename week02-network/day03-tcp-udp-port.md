# Day 03 - TCP / UDP 및 Port

## 1. 학습 목표

TCP와 UDP의 통신 방식 및 Port의 역할을 이해하고
웹 서버의 실행 상태와 HTTP 통신을 검증한다.

## 2. 핵심 개념

- TCP: 연결 지향형 전송 프로토콜
- UDP: 비연결형 전송 프로토콜
- Port: 통신 서비스 및 소켓을 구분하는 번호
- LISTEN: TCP 연결 요청 수신 대기 상태
- 3-Way Handshake: TCP 연결 수립 과정

## 3. 테스트 웹 서버 구성

```bash
mkdir -p ~/network-labs/day03-port
cd ~/network-labs/day03-port
echo "Cloud Engineering Network Lab" > index.html

python3 -m http.server 8080 --bind 127.0.0.1
```

Loopback 주소에 바인딩하여 로컬 통신만 수행하였다.

## 4. 실습 결과

| 검증 항목 | 결과 |
|---|---|
| TCP / UDP 소켓 조회 | PASS |
| 8080 웹 서버 실행 | PASS |
| HTTP GET 요청 | 200 OK |
| HTTP HEAD 요청 | 200 OK |
| 9090 웹 서버 실행 | PASS |
| 9090 LISTEN 확인 | PASS |
| 9090 HTTP 요청 | 200 OK |
| 웹 서버 종료 | PASS |

## 5. HTTP 오류 분석

### 발생 현상

GET /favicon.ico 요청에 대해 HTTP 404 발생

### 원인

요청한 아이콘 파일이 테스트 디렉터리에 존재하지 않음.

### 판단

HTTP 통신은 정상적으로 수행되었으며
특정 리소스가 존재하지 않아 발생한 응답이다.

## 6. 실무 활용

- 서비스 실행 및 Port 수신 대기 상태 확인
- HTTP 요청 및 응답 상태 분석
- TCP 연결 장애와 HTTP 응답 오류 구분
- 애플리케이션 로그 기반 장애 원인 분석

## 7. 보안

실제 내부 IP, MAC Address, Hostname은 공개하지 않는다.
외부 네트워크 노출 및 방화벽 설정 변경 없이 실습하였다.

## 8. 다음 학습

Day 04 - DNS
