# Day 01 - IP 주소 및 네트워크 기본 구조

## 1. 학습 목표

IP Address, Network Interface, Gateway 및
Routing의 기본 개념을 이해한다.

## 2. 주요 학습 개념

- IPv4: 32bit 논리적 네트워크 주소
- MAC Address: 링크 계층 인터페이스 주소
- Subnet: IP 네트워크 주소 범위
- Gateway: 다른 네트워크로 패킷을 전달하는 경로
- Loopback: 자기 자신과 통신하는 인터페이스
- CIDR: 네트워크 영역의 비트 길이 표현

## 3. 실습 결과

| 항목 | 결과 |
|---|---|
| Network Interface 조회 | PASS |
| IPv4 주소 조회 | PASS |
| Default Gateway 조회 | PASS |
| Loopback 통신 | 4/4 응답 |
| 독립 실습 | 3/3 PASS |
| 전체 실습 | 7/7 PASS |

## 4. 학습 내용

- WSL2의 가상 네트워크 인터페이스 확인
- Private IP 및 /20 CIDR 사용 확인
- Default Route 확인
- Loopback Ping 패킷 손실률 0% 확인

인터페이스 활성화 및 Loopback 통신 성공이
외부 네트워크 연결 성공을 의미하지는 않는다.

## 5. 보안 및 검증 범위

실제 IP, MAC Address 및 Hostname은 공개하지 않는다.

네트워크 설정을 변경하지 않고 조회 및
Loopback 통신 검증만 수행하였다.

## 6. 다음 학습

Day 02 - Subnet 및 CIDR
