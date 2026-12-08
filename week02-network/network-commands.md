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


## Day 03 - TCP / UDP 및 Port

| 명령어 | 기능 |
|---|---|
| ss -tuln | TCP 및 UDP 수신 관련 소켓 조회 |
| ss -tln | TCP 수신 대기 Port 조회 |
| ss -tln \| grep ":8080" | 8080 Port 조회 |
| python3 -m http.server | 테스트 웹 서버 실행 |
| curl URL | HTTP 요청 및 응답 확인 |
| curl -I URL | HTTP HEAD 요청 |
| curl --connect-timeout 3 URL | 연결 제한 시간 3초 설정 |
| Ctrl + C | Foreground 프로세스 중단 |

### 주요 옵션

- -t: TCP 소켓 조회
- -u: UDP 소켓 조회
- -l: 수신 대기 소켓 조회
- -n: 주소 및 Port를 숫자로 표시
- -m: Python 모듈 실행
- --bind: 서버가 사용할 로컬 주소 지정
- -I: HTTP HEAD 요청

### 실무 활용

서비스의 Port 상태와 HTTP 응답을 확인하여
네트워크 장애와 애플리케이션 장애를 구분한다.


## Day 04 - DNS

| 명령어 | 기능 |
|---|---|
| cat /etc/resolv.conf | DNS 설정 확인 |
| resolvectl status | DNS Resolver 상태 조회 |
| cat /etc/hosts | 로컬 호스트 이름 매핑 확인 |
| command -v dig | dig 설치 여부 확인 |
| sudo apt install bind9-dnsutils | DNS 조회 도구 설치 |
| getent hosts localhost | 로컬 이름 해석 |
| getent ahostsv4 example.com | IPv4 이름 해석 |
| dig example.com A | IPv4 Record 상세 조회 |
| dig example.com A +short | IPv4 Record 간략 조회 |
| dig example.com AAAA +short | IPv6 Record 조회 |
| dig example.com MX +short | 메일 Record 조회 |
| nslookup -type=A example.com | IPv4 Record 조회 |
| dig network-lab.invalid A | 존재하지 않는 도메인 조회 |
| curl -I https://example.com | HTTPS 응답 헤더 조회 |
| echo $? | 직전 명령어 종료 코드 확인 |

### 주요 DNS 응답 상태

| 상태 | 의미 |
|---|---|
| NOERROR | DNS 질의 정상 처리 |
| NXDOMAIN | 도메인 이름이 존재하지 않음 |
| SERVFAIL | DNS 질의 처리 실패 |
| REFUSED | DNS 서버가 질의 처리 거부 |
| Timeout | 제한 시간 내 응답 없음 |

### 주요 옵션 및 출력 항목

- +short: DNS 조회 결과 간략 출력
- -type: 조회할 Record 유형 지정
- TTL: DNS Record의 남은 캐시 유효시간
- ANSWER: DNS 응답 Record 개수
- Query Time: DNS 질의 응답 시간

### 실무 활용

DNS 이름 해석 상태와 실제 서비스 연결 상태를
구분하여 네트워크 장애 원인을 분석한다.

Exit Code가 0이더라도 DNS Status를 확인해야 한다.


## Day 05 - Routing 및 NAT

| 명령어 | 기능 |
|---|---|
| ip route show | Routing Table 조회 |
| ip route show default | Default Route 조회 |
| ip route get IP | 목적지별 경로 선택 결과 조회 |
| ip route show default \| awk '{print $3}' | Gateway IP 추출 |
| ip route show default \| awk '{print $5}' | Interface 이름 추출 |
| curl -w | 지정된 통신 결과 출력 |
| curl -sS | 진행률 숨김 및 오류 표시 |
| curl -o /dev/null | 응답 본문 폐기 |

### curl 통신 시간 분석

| 변수 | 의미 |
|---|---|
| time_namelookup | DNS 이름 해석 완료까지의 시간 |
| time_connect | TCP 연결 완료까지의 시간 |
| time_appconnect | TLS 연결 완료까지의 시간 |
| time_total | 전체 요청 소요 시간 |
| http_code | HTTP 응답 상태 코드 |

각 시간은 요청 시작 시점부터의 누적 시간이다.

### 실무 활용

- 목적지별 Routing 경로 분석
- Gateway 및 Interface 확인
- 네트워크 통신 지연 구간 분석
- Cloud Route Table 및 NAT Gateway 구성 이해


## Day 06 - Network Troubleshooting

| 명령어 | 기능 |
|---|---|
| pgrep -af "http.server 8080" | 웹 서버 프로세스 조회 |
| ss -tln | TCP 수신 대기 Port 조회 |
| ss -tln \| grep ":8080" | 특정 Port 조회 |
| curl --connect-timeout 3 URL | 제한 시간 내 연결 검증 |
| curl -I URL | HTTP HEAD 요청 |
| curl -i URL | HTTP 응답 헤더 및 본문 조회 |
| ls -l | 요청한 리소스의 파일 정보 확인 |
| grep -E | 정규표현식을 활용한 검색 |

### 장애 증상별 분석 기준

| 증상 | 우선 확인 대상 |
|---|---|
| Connection refused | Process, Port |
| Connection timeout | Routing, Firewall, Network |
| Could not resolve host | DNS 및 요청 주소 |
| NXDOMAIN | 도메인 존재 여부 |
| HTTP 404 | URL, 파일 및 리소스 |
| HTTP 500 | Application 내부 오류 |

### 실무 활용

장애 현상 파악, 원인 분석, 복구 및 정상화 검증을
구분하여 단계별로 수행한다.
