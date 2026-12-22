# Azure CLI Command Reference

## 기본 명령어 구조

az [관리 대상] [작업] [옵션]

예시: az group list --output table

- az: Azure CLI 실행 프로그램
- group: 관리 대상
- list: 수행 작업
- --output table: 출력 형식

## Day01 - Azure Fundamentals

### 1. 설치 및 환경 검증

| 명령어 | 설명 |
|---|---|
| command -v az | Azure CLI 실행 경로 확인 |
| az --version | Azure CLI 버전 확인 |
| dpkg --no-pager -l azure-cli | 패키지 설치 상태 확인 |
| sudo apt install azure-cli | Azure CLI 패키지 설치 |
| lsb_release -cs | Linux 배포판 코드명 확인 |
| dpkg --print-architecture | 패키지 아키텍처 확인 |

### 2. 인증 및 구독 관리

| 명령어 | 설명 |
|---|---|
| az login | Azure 계정 로그인 |
| az login --use-device-code | Device Code 인증 |
| az logout | Azure CLI 로그아웃 |
| az account clear | 구독 캐시 초기화 |
| az account show | 현재 연결된 구독 확인 |
| az account list | 접근 가능한 구독 목록 확인 |

Device Code 인증은 Tenant의 보안 정책에 의해 제한될 수 있다.

### 3. Region 및 Provider 관리

| 명령어 | 설명 |
|---|---|
| az account list-locations | Azure Region 목록 조회 |
| az provider list | Resource Provider 목록 조회 |
| az provider show --namespace NAME | 특정 Provider 정보 조회 |

### 4. Resource Group 관리

| 명령어 | 설명 |
|---|---|
| az group exists --name NAME | Resource Group 존재 여부 조회 |
| az group list | Resource Group 목록 조회 |
| az group show --name NAME | 특정 Resource Group 정보 조회 |
| az group create --name NAME --location REGION | Resource Group 생성 |
| az group update --name NAME --set KEY=VALUE | Resource Group 속성 수정 |
| az resource list --resource-group NAME | 내부 리소스 목록 조회 |

### 5. 출력 및 필터링 옵션

| 옵션 | 설명 |
|---|---|
| --query | JMESPath 기반 데이터 필터링 |
| --output table | 표 형태 출력 |
| --output json | JSON 형태 출력 |
| --output tsv | 탭으로 구분된 값 출력 |
| --name | 리소스 이름 지정 |
| --location | 생성 지역 지정 |
| --resource-group | Resource Group 지정 |
| --set | 리소스 속성 변경 |

### 6. JMESPath 주요 문법

| 문법 | 설명 |
|---|---|
| name | name 속성값 추출 |
| location | location 속성값 추출 |
| properties.provisioningState | 중첩 속성값 추출 |
| {Name:name,State:state} | 지정된 속성을 새로운 이름으로 출력 |
| [].name | 배열 내 각 항목의 name 추출 |
| [?조건] | 조건에 해당하는 항목만 선택 |
| length(@) | 조회 데이터의 개수 반환 |

### 7. 실무 운영 원칙

- 리소스 생성 전 현재 구독을 확인한다.
- Region 및 Resource Provider 지원 여부를 확인한다.
- 생성 전 동일한 이름의 리소스 존재 여부를 확인한다.
- 생성 후 Provisioning State 및 실제 리소스 정보를 검증한다.
- 리소스에 프로젝트 및 환경 구분용 Tag를 설정한다.
- CLI 조회 결과와 Portal 화면을 교차 검증한다.
- 출력 필터링을 활용하여 불필요한 계정 식별정보를 제외한다.
- 비용 및 보안 정책을 확인한 후 과금 대상 리소스를 생성한다.

## Day02 - Azure Virtual Network and Subnet

### Resource Provider 관리

| 명령어 | 설명 |
|---|---|
| az provider list | Provider 목록 조회 |
| az provider show --namespace Microsoft.Network | Network Provider 상태 조회 |
| az provider register --namespace Microsoft.Network --wait | Provider 등록 및 완료 대기 |

### Virtual Network 관리

| 명령어 | 설명 |
|---|---|
| az network vnet list | VNet 목록 조회 |
| az network vnet create | VNet 생성 |
| az network vnet show | VNet 상세 정보 조회 |
| az network vnet check-ip-address | IP 주소 할당 가능 여부 확인 |

### Subnet 관리

| 명령어 | 설명 |
|---|---|
| az network vnet subnet list | Subnet 목록 조회 |
| az network vnet subnet create | Subnet 생성 |
| az network vnet subnet show | Subnet 상세 정보 조회 |

### 네트워크 주소 분석

| Python 문법 | 설명 |
|---|---|
| ipaddress.ip_network() | CIDR 기반 네트워크 객체 생성 |
| network_address | 네트워크 주소 |
| broadcast_address | 브로드캐스트 주소 |
| netmask | 서브넷 마스크 |
| num_addresses | 전체 IP 주소 개수 |
| subnet_of() | 상위 네트워크에 포함되는지 확인 |
| overlaps() | 네트워크 주소 범위 중복 검사 |

### Azure CLI 주요 옵션

| 옵션 | 설명 |
|---|---|
| --resource-group | 대상 리소스 그룹 |
| --vnet-name | 대상 VNet 이름 |
| --address-prefixes | 네트워크 주소 범위 |
| --location | 리소스 배치 Region |
| --ip-address | 검사 대상 IP |
| --query | 필요한 결과 필터링 |
| --output json | JSON 형식 출력 |
| --output table | 표 형식 출력 |
| --output tsv | 텍스트 중심 출력 |
| --wait | 작업 완료 대기 |

### 핵심 계산식

- 호스트 비트: 32 - CIDR
- 전체 IP: 2의 호스트 비트 제곱
- 일반적인 IPv4 Subnet 가용 IP: 전체 IP - 2
- Azure Subnet 가용 IP: 전체 IP - 5
## Day03 - Azure Network Security Group

### NSG 관리 명령어

| 명령어 | 설명 |
|---|---|
| az network nsg create | NSG 생성 |
| az network nsg list | NSG 목록 조회 |
| az network nsg show | NSG 상세 정보 조회 |
| az network nsg rule create | 보안 규칙 생성 |
| az network nsg rule list | 사용자 정의 보안 규칙 조회 |
| az network nsg rule show | 개별 보안 규칙 조회 |
| az network nsg rule update | 보안 규칙 수정 |
| az network nsg rule delete | 보안 규칙 삭제 |
| az network vnet subnet update | Subnet 구성 변경 및 NSG 연결 |

### 주요 보안 규칙 옵션

| 옵션 | 설명 |
|---|---|
| --nsg-name | 대상 NSG 이름 |
| --priority | 규칙 적용 우선순위 |
| --direction | Inbound 또는 Outbound |
| --access | Allow 또는 Deny |
| --protocol | TCP, UDP 등 프로토콜 |
| --source-address-prefixes | 출발지 주소 범위 |
| --source-port-ranges | 출발지 포트 범위 |
| --destination-address-prefixes | 목적지 주소 범위 |
| --destination-port-ranges | 목적지 포트 범위 |
| --network-security-group | Subnet에 연결할 NSG |

### Azure CLI 데이터 처리

| 문법 | 설명 |
|---|---|
| length(@) | 조회 결과 개수 계산 |
| sort_by(@,&priority) | 우선순위 기준 정렬 |
| defaultSecurityRules[] | 기본 보안 규칙 조회 |
| networkSecurityGroup.id | 연결된 NSG 리소스 ID 조회 |

### 핵심 운영 원칙

- 낮은 Priority 숫자가 높은 우선순위를 의미한다.
- 서비스에 필요한 포트만 허용한다.
- 출발지 주소 범위를 필요한 대상으로 제한한다.
- NSG 연결 상태를 별도로 검증한다.
- 보안 정책 구성 검증과 실제 통신 검증을 구분한다.

## Day04 - Azure Virtual Machine

### SSH 인증키 및 파일 권한

```bash
ssh-keygen -t rsa -b 3072 -f ~/.ssh/azure-inventory-dev
ssh-keygen -lf ~/.ssh/azure-inventory-dev.pub
stat -c '%a' ~/.ssh/azure-inventory-dev
```

### Azure VM 관리

| 명령어 | 용도 |
|---|---|
| az vm list-skus | VM 사양 및 사용 제한 확인 |
| az vm list-usage | 지역별 VM 할당량 확인 |
| az vm create | VM 생성 |
| az vm show | VM 구성 확인 |
| az vm list --show-details | VM 실행 상태 확인 |
| az vm run-command invoke | VM 내부 명령 실행 |
| az vm start | VM 시작 |
| az vm stop | VM 중지 |
| az vm deallocate | VM 할당 해제 |

### SSH 원격 접속

```bash
ssh -i ~/.ssh/azure-inventory-dev labadmin@"$VM_IP"
```

### SSH 접속 장애 판단

| 결과 | 우선 확인 영역 |
|---|---|
| Connection timed out | NSG, Routing, 방화벽 |
| Connection refused | SSH 서비스 및 포트 상태 |
| Permission denied | 계정 및 인증키 |
| Fingerprint mismatch | 서버 신원 및 키 변경 여부 |

### 비용 관리

VM 중지와 할당 해제를 구분한다.
할당 해제 후에도 디스크 및 Public IP 비용은 발생할 수 있다.

## Day05 - Azure Server Deployment

### 원격 파일 전송 및 접속

| 명령어 | 설명 |
|---|---|
| scp -i | SSH 키 기반 파일 전송 |
| ssh -L | Local Port Forwarding |
| hostname | 현재 명령 실행 서버 확인 |
| exit | 원격 접속 세션 종료 |

### Nginx 설치 및 운영

```bash
sudo apt update
sudo apt install -y nginx
nginx -v
systemctl is-active nginx
systemctl is-enabled nginx
sudo nginx -t
```

### 파일 배포 및 검증

| 명령어 | 설명 |
|---|---|
| install -d -m 755 | 서비스 디렉터리 생성 |
| install -m 644 | 파일 복사 및 권한 지정 |
| sha256sum | 파일 무결성 확인 |
| ss -tln | TCP LISTEN 포트 확인 |
| curl -I | HTTP 응답 헤더 확인 |
| python3 -m json.tool | JSON 구문 확인 및 출력 |

### 주요 로그 경로

- /var/log/nginx/access.log
- /var/log/nginx/error.log

### 장애 판단 기준

| 증상 | 우선 확인 영역 |
|---|---|
| cannot stat | 실행 환경 및 파일 경로 |
| Connection refused | 서비스 및 LISTEN 포트 |
| Connection timed out | 네트워크 및 접근 제어 |
| HTTP 404 | 요청 경로 및 파일 존재 여부 |
| JSON Parsing Error | HTTP 응답 및 JSON 데이터 |

## Day06 - Azure Infrastructure Operations

### 시스템 및 서비스 운영

| 명령어 | 설명 |
|---|---|
| az vm start | Azure VM 시작 |
| az vm deallocate | Azure VM 할당 해제 |
| systemctl status nginx | 서비스 상세 상태 확인 |
| systemctl stop nginx | Nginx 서비스 중지 |
| systemctl start nginx | Nginx 서비스 시작 |
| ss -tln | TCP LISTEN 상태 확인 |
| journalctl -u nginx | Nginx 서비스 로그 조회 |
| cmp -s | 파일 내용 비교 |
| diff -u | 검증 결과 차이 확인 |

### Bash Script 검증

```bash
bash -n scripts/health-check.sh
```

문법 검사에 성공한 경우에만 스크립트를 실행한다.

```bash
bash -n scripts/health-check.sh && ./scripts/health-check.sh
```

### Health Check 종료 코드 설계

| Exit Code | 의미 |
|---|---|
| 0 | HEALTHY |
| 1 | UNHEALTHY |

실습 중 발생한 Bash 문법 오류의 종료 코드는 2였다.

### 핵심 운영 원칙

- VM 실행 상태와 애플리케이션 상태를 구분한다.
- 서비스, 포트, HTTP 응답, 업무 데이터를 종합 확인한다.
- 스크립트 문법 검사와 기능 검사를 구분한다.
- 복구 이후 정상 상태와 비교한다.
- 최초 실패 증빙을 보존한다.
