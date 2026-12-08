# Day 04 - DNS (Domain Name System)

## 1. 학습 목표

DNS의 이름 해석 원리와 주요 Record 유형을 이해하고
DNS 조회 및 통신 장애를 분석한다.

## 2. 핵심 개념

- DNS: 도메인 이름을 IP 주소 등의 정보로 해석하는 시스템
- Recursive Resolver: DNS 조회 및 캐시 관리
- Root Server: 최상위 도메인 담당 서버 안내
- TLD Server: 권한 있는 DNS 서버 정보 안내
- Authoritative Server: DNS Record 제공
- TTL: DNS Record의 캐시 유효시간

## 3. 주요 DNS Record

| Record | 기능 |
|---|---|
| A | IPv4 주소 매핑 |
| AAAA | IPv6 주소 매핑 |
| CNAME | 도메인 별칭 지정 |
| MX | 메일 서버 지정 |
| TXT | 인증 및 검증 정보 |
| NS | 권한 있는 DNS 서버 지정 |
| PTR | IP 주소의 역방향 이름 조회 |

## 4. DNS 조회 환경 구성

기존 Ubuntu 환경에 dig 및 nslookup이 설치되어
있지 않아 DNS 조회 도구를 설치하였다.

```bash
sudo apt install bind9-dnsutils
```

설치 이후 dig 및 nslookup 정상 실행 확인.

## 5. 실습 결과

| 검증 항목 | 결과 |
|---|---|
| dig A Record 조회 | PASS |
| dig AAAA Record 조회 | PASS |
| dig MX Record 조회 | PASS |
| nslookup IPv4 조회 | PASS |
| getent IPv4 이름 해석 | PASS |
| HTTPS 통신 | HTTP/2 200 |
| 존재하지 않는 도메인 조회 | NXDOMAIN |
| NXDOMAIN 조회 시 Exit Code | 0 |
| DNS 설정 및 Resolver 상태 | 결과 미확인 |

## 6. 오류 분석

### 명령어 실행 오류

- 현상: dig 및 nslookup 명령어 실행 불가
- 원인: DNS 조회 패키지 미설치
- 조치: bind9-dnsutils 설치
- 결과: DNS Record 정상 조회

### 존재하지 않는 도메인 조회

```bash
dig network-lab.invalid A
echo $?
```

- DNS Status: NXDOMAIN
- ANSWER: 0
- Exit Code: 0

DNS 질의에 대한 응답은 정상적으로 수신하였으나
조회 대상 도메인은 존재하지 않는다.

명령어의 정상 종료와 이름 해석 성공은 별개이다.

### Null MX Record

```bash
dig example.com MX +short
```

실행 결과: 0 .

해당 도메인이 이메일을 수신하지 않음을 확인하였다.

## 7. 실무 활용

- DNS 이름 해석 장애 분석
- DNS Record 등록 및 변경 검증
- DNS 응답 상태와 Exit Code 구분
- DNS 장애와 서비스 연결 장애 구분

## 8. 보안 및 검증 범위

공개 테스트 도메인을 사용하여 실습하였다.
실제 내부 IP, DNS Server, Hostname은 공개하지 않는다.

DNS 조회 도구를 설치하였으며
DNS 서버 및 네트워크 설정은 변경하지 않았다.

## 9. 다음 학습

Day 05 - Routing 및 NAT

