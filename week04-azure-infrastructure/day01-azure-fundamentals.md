# Week04 Day01 - Azure Fundamentals

## 1. 학습 목표

- Azure 리소스 관리 계층 이해
- 개인 학습용 Azure 구독 구성
- 무료 크레딧 및 비용 관리
- Azure CLI 설치 및 인증
- Region 및 Resource Provider 확인
- Resource Group 생성 및 Tag 관리

## 2. 실습 환경

| 항목 | 구성 |
|---|---|
| Local OS | Ubuntu 24.04 LTS / WSL2 |
| Cloud Platform | Microsoft Azure |
| Management Tool | Azure Portal / Azure CLI |
| Azure CLI Version | 2.94.1 |
| Subscription | Personal Azure Subscription |
| Subscription State | Enabled |
| RBAC Role | Owner |
| Region | Korea Central |

## 3. Azure 관리 계층

- Tenant: 사용자 및 인증 정보 관리
- Management Group: 여러 구독의 통합 관리
- Subscription: 비용, 권한 및 리소스 관리 단위
- Resource Group: 관련 리소스의 논리적 관리 단위
- Resource: 실제 Azure 서비스 구성 요소

Azure Resource Manager를 통해 리소스 생성, 조회, 수정 및 삭제 작업을 수행한다.

## 4. 비용 관리

개인 무료 체험 구독의 크레딧 적용 상태와 비용 정보를 확인하였다.

| 항목 | 설정 및 확인 결과 |
|---|---|
| Trial Period | 30일 |
| Initial Credit Balance | 268,480 KRW (확인 당시 잔액) |
| Credit Usage | 0.00% |
| Payment Due | 0 KRW |
| Budget Name | Budget-Cloud-LAB |
| Budget Scope | Billing Account |
| Monthly Budget | 10 USD |
| Alert Threshold | 50%, 80%, 100% |
| Alert Method | Email |
| Budget Expiration | 2027-01-31 |

### 비용 관리 원칙

- 무료 체험 구독을 유지한다.
- 종량제 구독으로 업그레이드하지 않는다.
- 지출 한도를 해제하지 않는다.
- Budget은 비용 알림 기능이며 사용량을 자동으로 차단하지 않는다.
- VM 및 기타 과금 리소스의 생성 전 예상 비용을 확인한다.
- 실습 종료 후 불필요한 리소스를 정리한다.

정확한 크레딧 만료일과 Spending Limit 적용 여부는 추가 확인이 필요하다.

## 5. Azure CLI 설치

Microsoft 공식 패키지 저장소를 이용하여 Ubuntu에 Azure CLI를 설치하였다.

- 필수 패키지 설치
- Microsoft GPG Key 등록 절차
- Microsoft 패키지 저장소 등록 절차
- apt를 활용한 Azure CLI 설치
- dpkg 및 버전 조회를 통한 설치 상태 확인

### 설치 검증 결과

- CLI Version: 2.94.1
- Executable Path: /usr/bin/az
- Package Status: Installed

## 6. Azure CLI 인증

최초 Device Code 방식으로 로그인하였으나 Resource Group 조회 과정에서 AADSTS530035 오류가 발생하였다.

기존 인증 세션 및 구독 캐시를 초기화한 후 브라우저 기반 인증 방식으로 변경하였다.

### 인증 복구 결과

- Azure 계정 로그인 성공
- Subscription State: Enabled
- Default Subscription: True
- Azure Resource Manager API 조회 성공
- Exit Code: 0

Entra ID의 보안 정책은 변경하지 않았다.

## 7. Region 및 Resource Provider

### Region 확인

| Region | CLI Name |
|---|---|
| Korea Central | koreacentral |
| Korea South | koreasouth |

실습 대상 Region으로 Korea Central을 선정하였다.

### Resource Provider 등록 상태

| Provider | State |
|---|---|
| Microsoft.Compute | NotRegistered |
| Microsoft.Network | NotRegistered |
| Microsoft.Storage | NotRegistered |

필요한 Resource Provider는 해당 서비스 구축 단계에서 등록할 예정이다.

## 8. Resource Group 구축

| 항목 | 설정값 |
|---|---|
| Resource Group | rg-cloud-lab-dev |
| Location | koreacentral |
| Provisioning State | Succeeded |
| Resource Count | 0 |

### Tag 구성

| Key | Value |
|---|---|
| Project | CloudEngineering |
| Environment | Development |
| Purpose | Learning |
| ManagedBy | AzureCLI |

Azure CLI를 통해 Resource Group을 생성하고 Tag를 설정하였다.

Azure Portal에서 Region 및 Tag 설정이 일치하는 것을 교차 검증하였다.

## 9. 독립 실습 결과

| ID | 검증 항목 | Result |
|---|---|---|
| Q1 | Azure CLI 실행 경로 | PASS |
| Q2 | 현재 구독 조회 | PASS |
| Q3 | Resource Group 존재 여부 | PASS |
| Q4 | Resource Group 지역 조회 | PASS |
| Q5 | 내부 리소스 개수 확인 | PASS |
| Q6 | Azure 관리 계층 | PASS |
| Q7 | Resource Provider | PASS |
| Q8 | Azure 비용 관리 | PASS |
| Q9 | Azure CLI 인증 오류 판단 | PASS |
| Q10 | Tag 관리 | PASS |

최종 결과: 10/10 PASS

명령어 힌트가 제공된 환경에서 검증하였다.

## 10. 핵심 학습 내용

- Azure의 인증과 리소스 접근 권한은 구분해야 한다.
- Owner 권한을 보유해도 인증 보안 정책에 의해 접근이 제한될 수 있다.
- Budget과 Spending Limit의 역할은 다르다.
- Resource Provider는 필요한 서비스를 제공하는 관리 단위이다.
- Resource Group을 활용하여 관련 리소스의 수명 주기를 관리한다.
- Resource Group의 Tag는 기본적으로 하위 리소스에 자동 상속되지 않는다.
- Azure CLI의 query 옵션으로 필요한 데이터만 추출할 수 있다.

## 11. 실습 범위 및 한계

- 개인 학습용 Azure 구독에서 수행하였다.
- Resource Group 생성 및 Tag 설정까지만 수행하였다.
- VM, VNet, Disk 등은 아직 생성하지 않았다.
- 인증 오류의 세부 정책 차단 원인은 감사 로그로 검증하지 않았다.
- 공개 저장소에는 계정 식별정보 및 인증정보를 등록하지 않는다.

## 12. 실습 산출물

- [Resource Group Configuration](labs/day01/resource-group.json)
- [Resource Provider Status](labs/day01/provider-status.json)
- [Azure CLI Commands](azure-commands.md)
- [Troubleshooting Records](troubleshooting.md)

## 13. Next Step

Week04 Day02 - Azure Networking

VNet, Subnet 및 CIDR 설계를 실제 Azure 환경에 적용한다.
