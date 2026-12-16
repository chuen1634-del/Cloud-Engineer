# Week 04 - Day 03. Azure NSG 및 네트워크 접근 제어

## 01. 실습 목표

- Network Security Group의 역할 이해
- Inbound 및 Outbound 트래픽 구분
- IP, Protocol, Port 기반 보안 규칙 구성
- 보안 규칙 우선순위 이해
- NSG와 Subnet 연결 및 구성 검증

## 02. 실습 환경

| 항목 | 구성 |
|---|---|
| Region | Korea Central |
| Resource Group | rg-cloud-lab-dev |
| VNet | vnet-cloud-lab-dev |
| VNet CIDR | 10.10.0.0/16 |
| Subnet | snet-server-dev |
| Subnet CIDR | 10.10.1.0/24 |
| NSG | nsg-server-dev |

## 03. NSG 주요 개념

NSG는 Azure 네트워크의 Inbound 및 Outbound 트래픽을 제어하는 보안 기능이다.

출발지, 목적지, 프로토콜 및 포트를 기준으로 트래픽을 허용하거나 차단할 수 있다.

사용자 정의 규칙의 Priority 범위는 100~4096이며 숫자가 작을수록 먼저 평가된다.

규칙의 조건이 일치하면 해당 방향에서 이후 규칙은 평가하지 않는다.

## 04. 기본 보안 규칙

| Priority | Name | Direction | Access |
|---|---|---|---|
| 65000 | AllowVnetInBound | Inbound | Allow |
| 65001 | AllowAzureLoadBalancerInBound | Inbound | Allow |
| 65500 | DenyAllInBound | Inbound | Deny |
| 65000 | AllowVnetOutBound | Outbound | Allow |
| 65001 | AllowInternetOutBound | Outbound | Allow |
| 65500 | DenyAllOutBound | Outbound | Deny |

Azure Portal에서 기본 보안 규칙 6개를 확인하였다.

## 05. 사용자 정의 보안 규칙

| Priority | Name | Source | Destination | Port | Access |
|---|---|---|---|---|---|
| 100 | Allow-SSH-Internal | 10.10.0.0/16 | 10.10.1.0/24 | TCP 22 | Allow |
| 110 | Allow-HTTP-Internal | 10.10.0.0/16 | 10.10.1.0/24 | TCP 80 | Allow |
| 400 | Deny-Other-Inbound | Any | Any | Any | Deny |

내부 네트워크의 SSH 및 HTTP 접근을 허용하고 나머지 신규 Inbound 연결을 차단하도록 구성하였다.

사용자 정의 차단 규칙은 기본 Inbound 허용 규칙보다 먼저 적용된다.

향후 외부 관리 접속 및 Load Balancer를 구성할 경우 필요한 허용 규칙을 별도로 검토해야 한다.

## 06. NSG와 Subnet 연결

Azure CLI를 활용하여 nsg-server-dev를 snet-server-dev에 연결하였다.

Subnet에 연결된 NSG 리소스 ID와 생성한 NSG의 리소스 ID를 비교하여 일치 여부를 검증하였다.

Azure Portal에서도 연결된 Subnet을 확인하였다.

## 07. Network Watcher 확인

구독 내 리소스 조회 과정에서 NetworkWatcher_koreacentral 리소스를 확인하였다.

Network Watcher는 Azure 네트워크 모니터링 및 장애 진단을 위한 서비스이며 VNet 생성 시 자동으로 활성화될 수 있다.

## 08. 최종 구성 검증

| 검증 항목 | 결과 |
|---|---|
| NSG 생성 및 상태 | PASS |
| 기본 보안 규칙 6개 | PASS |
| SSH 허용 규칙 | PASS |
| HTTP 허용 규칙 | PASS |
| 기타 Inbound 차단 규칙 | PASS |
| Subnet 연결 | PASS |
| CLI 및 Portal 구성 비교 | PASS |

최종 구성 검증: 7/7 PASS

## 09. 실무 적용 및 학습 성과

- 필요한 서비스 및 출발지 주소만 허용하는 접근 제어 원칙을 이해하였다.
- 보안 규칙의 우선순위에 따라 통신 허용 및 차단 결과가 달라짐을 학습하였다.
- NSG 생성뿐만 아니라 실제 Subnet 연결 여부까지 검증하였다.
- 네트워크 장애 발생 시 NSG, 라우팅, 운영체제 방화벽, 서비스 실행 상태를 함께 확인해야 한다.

## 10. 검증 한계

현재 VM이 배치되지 않았으므로 실제 SSH 및 HTTP 패킷의 허용과 차단은 검증하지 않았다.

본 실습은 네트워크 보안 정책 구성 및 연결 검증 단계이다.

## 11. 실습 증빙

- [NSG 구성 정보](labs/day03/nsg.json)
- [사용자 정의 보안 규칙](labs/day03/security-rules.json)
- [기본 보안 규칙](labs/day03/default-rules.json)
- [Subnet 연결 검증](labs/day03/association-result.txt)

공개 저장소에는 실제 구독 ID, 인증 정보 및 개인 식별 정보를 포함하지 않는다.

