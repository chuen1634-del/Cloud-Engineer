# Week 04 - Day 02. Azure Virtual Network 및 Subnet

## 01. 실습 목표

- Azure 가상 네트워크 구성 원리 이해
- CIDR 기반 네트워크 주소 설계
- Resource Provider 등록 및 관리
- Azure CLI 기반 VNet 및 Subnet 구축
- Azure 예약 IP와 실제 할당 가능 IP 검증

## 02. 실습 환경

| 항목 | 구성 |
|---|---|
| Cloud Provider | Microsoft Azure |
| Region | Korea Central |
| Resource Group | rg-cloud-lab-dev |
| VNet | vnet-cloud-lab-dev |
| VNet CIDR | 10.10.0.0/16 |
| Subnet | snet-server-dev |
| Subnet CIDR | 10.10.1.0/24 |
| Management Tool | Azure CLI, Azure Portal |

## 03. 주요 개념

### Virtual Network

Azure 리소스 간 네트워크 통신을 구성하기 위한 논리적인 가상 네트워크이다.

### Subnet

VNet 주소 공간을 서버 및 서비스의 역할에 따라 분리하는 네트워크 영역이다.

향후 웹 서버, 애플리케이션 서버, 데이터베이스 서버를 별도의 Subnet으로 구성할 수 있다.

### Resource Provider

Azure 리소스 유형을 제공하고 관리하는 서비스 단위이다.

Microsoft.Network Provider의 초기 상태가 NotRegistered임을 확인하고 등록을 수행하였다.

등록 이후 Registered 상태 및 VNet 생성 성공을 확인하였다.

## 04. 네트워크 주소 설계

| 항목 | VNet | Subnet |
|---|---|---|
| CIDR | 10.10.0.0/16 | 10.10.1.0/24 |
| 전체 IP | 65,536 | 256 |
| Azure 예약 IP | Subnet 단위 적용 | 5 |
| 할당 가능 IP | Subnet 구성에 따라 결정 | 251 |

Subnet이 VNet의 주소 공간에 포함되는지 Python ipaddress 모듈을 활용하여 검증하였다.

현재 WSL에서 확인한 네트워크 주소 범위와 중복되지 않음을 확인하였다.

단, 전체 사내 네트워크 및 VPN과의 주소 중복 여부까지 검증한 것은 아니다.

## 05. Azure 예약 IP 검증

| IP 주소 | 할당 가능 여부 |
|---|---|
| 10.10.1.0 | false |
| 10.10.1.1 | false |
| 10.10.1.2 | false |
| 10.10.1.3 | false |
| 10.10.1.4 | true |
| 10.10.1.10 | true |
| 10.10.1.254 | true |
| 10.10.1.255 | false |

Azure는 각 Subnet의 처음 4개 주소와 마지막 주소를 예약한다.

전체 256개 주소 중 예약 주소 5개를 제외한 251개 주소를 리소스에 할당할 수 있다.

## 06. 리소스 태그 관리

| Tag | Value |
|---|---|
| Project | CloudEngineering |
| Environment | Development |
| Purpose | Learning |
| ManagedBy | AzureCLI |

리소스의 목적, 운영 환경 및 관리 방식을 식별할 수 있도록 태그를 적용하였다.

## 07. 최종 검증 결과

- Resource Provider 등록: PASS
- Resource Group 상태: Succeeded
- VNet 생성: Succeeded
- Subnet 생성: Succeeded
- 예약 IP 검사: PASS
- 가용 IP 검사: PASS
- Azure Portal 및 CLI 구성 비교: PASS
- Azure Portal 가용 IP: 251개

## 08. 실무 적용 및 학습 성과

클라우드 서버를 배포하기 전에 네트워크 주소 범위와 Subnet을 설계해야 한다.

온프레미스 또는 다른 클라우드 네트워크와 연동할 경우 IP 주소 중복 여부를 사전에 확인해야 한다.

가상 네트워크 구성 완료가 서버 통신 및 보안 검증 완료를 의미하지는 않는다.

현재는 VM과 NSG를 배치하기 전의 네트워크 기반 구축 단계이다.

## 09. 실습 증빙

- [VNet 구성 정보](labs/day02/vnet.json)
- [Subnet 구성 정보](labs/day02/subnet.json)
- [IP 할당 가능 여부 검사](labs/day02/ip-availability.txt)

공개 증빙에는 실제 계정 정보, 구독 ID, 인증 정보 및 사내 네트워크 정보를 포함하지 않는다.
