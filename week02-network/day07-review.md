# Day 07 - Network 핵심 복습 및 독립 실습

## 1. 학습 목표

Network 기본 기술을 복습하고 상황에 맞는
명령어 선택 및 장애 분석 능력을 학습한다.

## 2. 독립 실습 결과

| 항목 | 결과 |
|---|---|
| IPv4 및 Interface 조회 | PASS |
| Subnet 및 CIDR 계산 | PASS |
| Default Gateway 확인 | PASS |
| 목적지별 Routing 확인 | PASS |
| DNS A Record 조회 | PASS |
| NXDOMAIN 및 Exit Code 확인 | PASS |
| 9090 웹 서버 실행 | PASS |
| Process 및 Port 확인 | PASS |
| 재고 페이지 HTTP 통신 | PASS |
| 서버 종료 및 연결 실패 검증 | PASS |

일부 항목은 가이드 기반의 보완 실습 후 완료하였다.

## 3. Subnet 계산 결과

가상 IP: 192.168.20.35/27

- Network Bit: 27
- Host Bit: 5
- 전체 IP: 32
- 사용 가능 IP: 30

## 4. 실무 상황 판단

- Process 및 TCP Port 장애: pgrep, ss
- DNS 이름 해석 장애: dig, getent
- 내부 서버의 외부 통신: SNAT

장애 판단 객관식 3/3 정답.
오류 메시지와 장애 분석 명령어의 차이를 보완하였다.

## 5. 서비스 운영 검증

- 웹 서버 Port: 9090
- 재고 페이지 HTTP 응답: 200 OK
- 테스트 재고 수량: 650
- 서버 종료 후 LISTEN 정보 없음
- 서버 종료 후 curl Error 7 발생

## 6. Week 02 학습 결과

- IP Address 및 Subnet 기본 개념
- TCP / UDP 및 Port 이해
- DNS Record 조회 및 오류 분석
- Routing Table 및 Gateway 분석
- NAT, SNAT, DNAT 개념 이해
- HTTP 404 장애 재현 및 복구
- Network 핵심 명령어 독립 실습

## 7. 학습 한계 및 보완 방향

- 가이드 기반 실습에서 독립 실습으로 전환 필요
- 실제 NAT 및 Routing 구성은 향후 실습 예정
- 실제 DNS 서버 구축은 수행하지 않음
- 장애 상황별 명령어 선택 능력 추가 숙련 필요
- Day 06 NET-INC-001~003은 결과 미확인 상태 유지

## 8. 보안

실제 내부 IP, MAC Address, 계정 및 Hostname은
공개 자료에 포함하지 않는다.

## 9. 다음 학습

Week 03 - Linux Server Operations
