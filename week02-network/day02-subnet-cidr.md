# Day 02 - Subnet 및 CIDR

## 1. 학습 목표

Subnet과 CIDR의 관계를 이해하고
네트워크 주소 및 사용 가능한 IP 범위를 계산한다.

## 2. 핵심 개념

- Subnet: 논리적으로 구분된 네트워크
- CIDR: Network 영역의 비트 길이
- Subnet Mask: Network와 Host 영역 구분
- Network Address: 네트워크의 시작 주소
- Broadcast Address: 일반적인 Subnet의 마지막 주소

### IP 개수 계산 공식

- Host Bit = 32 - CIDR
- 전체 IP = 2^Host Bit
- 일반적인 사용 가능 IP = 전체 IP - 2

## 3. 실습 결과

가상 IP 주소: 192.168.10.70/26

| 항목 | 결과 |
|---|---|
| Network Bit | 26 |
| Host Bit | 6 |
| Subnet Mask | 255.255.255.192 |
| Network Address | 192.168.10.64 |
| Broadcast Address | 192.168.10.127 |
| 전체 IP | 64 |
| 사용 가능 IP | 62 |
| First Host | 192.168.10.65 |
| Last Host | 192.168.10.126 |

## 4. 동일 Subnet 검증

```python
import ipaddress

net = ipaddress.ip_network("192.168.10.70/26", strict=False)

print(ipaddress.ip_address("192.168.10.130") in net)
```

실행 결과: False

두 장치는 서로 다른 Subnet에 속한다.

## 5. 학습 결과

- Python ipaddress 라이브러리 활용
- Subnet 주소 범위 계산 성공
- 동일 네트워크 여부 검증 성공
- CIDR과 Host Bit 계산 오류 보완

실습에는 가상 IP 주소를 사용하였으며
실제 네트워크 설정은 변경하지 않았다.

## 6. 다음 학습

Day 03 - TCP / UDP 및 Port

