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
