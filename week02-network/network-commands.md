# Network 누적 명령어 사전

## Day 01 - IP 주소 및 네트워크 기본 구조

| 명령어 | 기능 |
|---|---|
| ip link show | 네트워크 인터페이스 조회 |
| ip addr show | 전체 IP 주소 조회 |
| ip -4 addr show | IPv4 주소 조회 |
| ip -br addr | IP 주소 간략 조회 |
| ip -4 -br addr | IPv4 주소 간략 조회 |
| ip route show | Routing Table 조회 |
| ip route \| grep "default" | 기본 Gateway 정보 추출 |
| ping -c 4 127.0.0.1 | Loopback 통신 4회 검사 |

### 주요 옵션

- -4: IPv4 정보만 조회
- -br: 정보를 간략하게 표시
- -c: Ping 요청 횟수 지정
- grep: 필요한 문자열 검색
- Pipe: 앞 명령어의 출력을 다음 명령어로 전달

### 실무 활용

네트워크 장애 발생 시 인터페이스 상태,
IP 주소, Routing 정보를 확인하는 데 활용한다.


## Day 02 - Subnet 및 CIDR

| 명령어 및 함수 | 기능 |
|---|---|
| python3 --version | Python 버전 확인 |
| python3 -c | Python 코드 직접 실행 |
| import ipaddress | IP 주소 관리 라이브러리 호출 |
| ip_network() | 네트워크 주소 계산 |
| ip_address() | IP 주소 객체 생성 |
| strict=False | Host 주소를 네트워크 주소로 변환 |
| net.netmask | Subnet Mask 조회 |
| net.network_address | Network Address 조회 |
| net.broadcast_address | Broadcast Address 조회 |
| net.num_addresses | 전체 IP 개수 조회 |
| in net | 해당 네트워크에 속하는지 검사 |

### 네트워크 주소 계산 예시

```bash
python3 -c "import ipaddress; print(ipaddress.ip_network('192.168.10.70/26', strict=False))"
```

실행 결과: 192.168.10.64/26

### 실무 활용

- Cloud VNet 및 VPC 주소 범위 설계
- Subnet별 IP 할당 범위 확인
- 네트워크 주소 중복 여부 분석
- Routing 및 Firewall 정책 설정
