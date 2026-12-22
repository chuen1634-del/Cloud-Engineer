# Week04 Day04 - Azure Virtual Machine

## 1. 학습 목표

- Azure Linux VM 구축
- SSH 공개키 및 개인키 인증 이해
- NSG 기반 네트워크 접근 제어
- Linux 서버 원격 접속
- VM 할당 해제를 통한 비용 관리

## 2. 인프라 구성

| 항목 | 설정값 |
|---|---|
| Resource Group | rg-cloud-lab-dev |
| Region | Korea Central |
| VNet | vnet-cloud-lab-dev |
| Subnet | snet-server-dev |
| NSG | nsg-server-dev |
| VM | vm-inventory-dev |
| VM Size | Standard_B2ls_v2 |
| OS | Ubuntu 24.04.5 LTS |
| Authentication | SSH RSA 3072bit |
| Private IP | 10.10.1.4 |
| Admin User | labadmin |

## 3. VM 사양 선정

Standard_B1s 및 Standard_B2s는 현재 구독에서
사용 제한이 확인되었다.

사용 제한이 없는 Standard_B2ls_v2를 선정하고
기존 VNet, Subnet, NSG를 재사용하여 VM을 구축하였다.

## 4. SSH 인증 구성

- RSA 3072bit SSH Key 생성
- SSH 디렉터리 권한 700
- Private Key 권한 600
- Public Key 권한 644
- Private Key Passphrase 설정
- Azure VM에 공개키 기반 인증 구성

## 5. 네트워크 접근 제어 검증

### 변경 전

- VM 상태: Running
- 외부 SSH 접근 허용 규칙 없음
- SSH 접속 결과: Connection timed out

### 변경 후

- 임시 SSH 허용 규칙 생성
- Priority: 120
- Source: 관리자 공인 IP /32
- Destination: VM Private IP /32
- Protocol: TCP
- Destination Port: 22
- Access: Allow

SSH 접속에 성공하였다.

## 6. 서버 신원 검증

Azure Run Command를 이용하여 서버의
SSH Host Fingerprint를 확인하였다.

SSH 최초 접속 시 표시된 ED25519 Fingerprint와
일치하는 것을 확인하였다.

## 7. 원격 접속 결과

- Ubuntu 24.04.5 LTS 접속 성공
- SSH 개인키 및 Passphrase 인증 성공
- Private IP: 10.10.1.4
- SSH 세션 정상 종료

## 8. 보안 및 비용 관리

- 임시 SSH 허용 규칙 삭제
- VM Deallocate 수행
- 최종 전원 상태: VM deallocated

VM 할당 해제 이후에도 디스크 및 Public IP
비용이 발생할 수 있음을 확인하였다.

## 9. 최종 결과

- Azure VM 구축: PASS
- 네트워크 접근 제어: PASS
- SSH 인증: PASS
- 서버 신원 검증: PASS
- 원격 접속: PASS
- VM 할당 해제: PASS

추가 Linux 운영 명령어 검증과 애플리케이션 배포는
Day05 실습에서 수행한다.

## 10. 보안 및 검증 범위

공개 저장소에 개인키, 인증 정보, 실제 공인 IP,
구독 ID 및 계정 정보를 등록하지 않는다.

본 실습은 학습용 Azure 환경에서 수행하였으며
실제 상용 서버 운영 경험은 아니다.
