# Day 05 - Routing 및 NAT

## 1. 학습 목표

Routing Table을 분석하고 목적지별 패킷 전달 경로를 확인한다.
NAT와 SNAT, DNAT의 역할을 이해한다.

## 2. 핵심 개념

- Routing: 목적지 네트워크로 패킷을 전달할 경로 선택
- Routing Table: 목적지별 패킷 전달 경로 정보
- Default Route: 더 구체적인 경로가 없을 때 사용하는 기본 경로
- Next Hop: 패킷을 다음으로 전달할 대상
- Longest Prefix Match: 가장 구체적인 네트워크 경로 우선 선택
- NAT: 패킷의 IP 주소 변환
- SNAT: 출발지 IP 주소 변환
- DNAT: 목적지 IP 주소 변환

## 3. Routing 실습

```bash
ip route show
ip route show default
ip route get 127.0.0.1
ip route get 8.8.8.8
ip route get 1.1.1.1
```

| 목적지 | Interface | 경로 유형 |
|---|---|---|
| 127.0.0.1 | lo | Local Route |
| 8.8.8.8 | eth0 | Default Route |
| 1.1.1.1 | eth0 | Default Route |

외부 목적지에 대해 동일한 Default Gateway가
선택되는 것을 확인하였다.

## 4. Routing 정보 추출

```bash
ip route show default | awk '{print $3}'
ip route show default | awk '{print $5}'
```

- Gateway IP 추출: PASS
- Interface 이름 추출: eth0

## 5. HTTPS 통신 검증

```bash
curl -sS -o /dev/null \
  --connect-timeout 5 \
  --max-time 10 \
  -w 'DNS: %{time_namelookup}s\nTCP: %{time_connect}s\nTLS: %{time_appconnect}s\nTotal: %{time_total}s\nHTTP: %{http_code}\n' \
  https://example.com
```

- DNS 이름 해석: PASS
- HTTPS 연결 및 응답: PASS
- HTTP Status: 200
- 통신 단계별 누적 시간 및 구간별 시간 분석

## 6. NAT 실무 상황 판단

내부 서버에서 인터넷으로 소프트웨어를 업데이트하는 경우
출발지 IP 주소를 변환하는 SNAT 방식이 적합하다.

Routing은 패킷의 전달 경로를 결정하며
NAT는 패킷의 주소를 변환한다.

## 7. 실습 결과

| 검증 항목 | 결과 |
|---|---|
| Routing Table 조회 | PASS |
| 목적지별 경로 확인 | PASS |
| Gateway IP 추출 | PASS |
| HTTPS 통신 검증 | PASS |
| 독립 실습 | 3/3 PASS |
| 전체 실습 | 7/7 PASS |

## 8. 보안 및 검증 범위

실제 내부 IP, Gateway 주소 및 Hostname은 공개하지 않는다.

Routing Table 및 네트워크 설정을 변경하지 않았다.
NAT 변환 원리를 학습하였으나 실제 NAT 구축 및
패킷 주소 변환 검증은 수행하지 않았다.

## 9. 다음 학습

Day 06 - Network Troubleshooting

