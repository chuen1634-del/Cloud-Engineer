# Cloud Engineer Journey

## Project Overview
Cloud / Infrastructure Engineer 직무 전환을 목표로 진행하는 8주간의 실습 프로젝트입니다.

이론 학습과 함께 실제 인프라 구축, 운영, 장애 대응 경험을 쌓고 실습 결과를 Git으로 관리합니다.

## Learning Objectives

- Linux 시스템 운영 및 관리
- Network 기본 원리 및 통신 구조 이해
- Cloud Infrastructure 구축
- 서버 및 서비스 운영
- Troubleshooting 및 Monitoring
- Git 기반 기술 문서 관리

## Learning Roadmap

| Week | Topic | Status |
|---|---|---|
| 01 | Linux Fundamentals | Completed |
| 02 | Network Fundamentals | Completed |
| 03 | Linux Server | Completed |
| 04 | Azure Infrastructure | In Progress |
| 05 | Web Server | Pending |
| 06 | Troubleshooting | Pending |
| 07 | Monitoring | Pending |
| 08 | Final Project | Pending |

## Lab Environment

- Host OS: Windows
- Linux: Ubuntu 24.04 LTS
- Virtualization: WSL2
- Version Control: Git

## Documentation Policy

- 실제 수행한 실습 결과를 기록한다.
- 명령어의 목적과 실행 결과를 기록한다.
- 오류 발생 시 원인과 해결 과정을 문서화한다.
- 개인정보 및 회사 시스템 식별 정보는 공개하지 않는다.

## Week 01 - Linux 기초 (Linux Fundamentals)

### 1. 학습 진행 현황

| Day | 학습 주제 | 진행 상태 |
|---|---|---|
| Day 01 | WSL2 및 Ubuntu 환경 구축 | 완료 |
| Day 02 | Linux 파일 시스템 | 완료 |
| Day 03 | 파일 관리 및 설정 복구 | 완료 |
| Day 04 | Linux 로그 분석 | 완료 |
| Day 05 | 사용자 및 접근 권한 관리 | 실습 및 복원 검증 완료 |
| Day 06 | Linux 통합 실습 및 운영 자동화 | 실습 및 재현성 검증 완료 |
| Day 07 | 주간 학습 복습 및 정리 | 완료 |

### 2. 주요 실습 성과

| 구분 | 주요 실습 내용 | 검증 결과 |
|---|---|---|
| Day 01 | Linux 환경 구축 및 GitHub 연동 | Ubuntu 및 Git 환경 구축 |
| Day 02 | 파일 시스템 구조 및 경로 관리 | 디렉터리 구조 구성 및 검증 |
| Day 03 | 파일 관리, 백업 및 설정 복구 | SHA-256 기반 원본 무결성 확인 |
| Day 04 | 로그 분석 및 장애 원인 분석 | 환경 복원 및 파일 24개 무결성 검증 |
| Day 05 | 사용자, 그룹, ACL 및 특수 권한 | 환경 복원 자동 검증 56개 통과 |
| Day 06 | 프로세스 관리, 장애 대응 및 상태 점검 자동화 | 장애 탐지 5/5, 회귀 검증 31/31, 환경 재현 47/47 |

### 3. 실습 문서 (Lab Documentation)

#### Day 01 - 환경 구축

- [WSL2 및 Ubuntu 환경 구축](week01-linux/day01-ubuntu-setup.md)

#### Day 04 - Linux 로그 분석

- [로그 분석 실습 보고서](week01-linux/day04-log-analysis.md)
- [장애 원인 분석 보고서](week01-linux/labs/day04/sample-data/server/reports/incident-report.md)
- [실습 환경 복원 가이드](week01-linux/labs/day04/README.md)

#### Day 05 - Linux 사용자 및 접근 권한 관리

- [사용자 및 접근 권한 관리 실습 보고서](week01-linux/day05-user-permissions.md)
- [실습 환경 복원 가이드](week01-linux/labs/day05/README.md)
- [최종 테스트 결과 보고서](week01-linux/labs/day05/evidence/test-results.md)
- [환경 복원 자동 검증 결과](week01-linux/labs/day05/evidence/verification-output.txt)
- [Git Index 기반 자동 검증 결과](week01-linux/labs/day05/evidence/staged-verification-output.txt)

#### Day 06 - Linux 통합 운영 및 자동화

- [통합 실습 보고서](week01-linux/day06-integrated-lab.md)
- [Health Check 사용 가이드](week01-linux/labs/day06/health-check-guide.md)
- [Health Check 검증 결과](week01-linux/labs/day06/evidence/health-check-results.md)
- [환경 재현성 검증 결과](week01-linux/labs/day06/evidence/reproducibility-results.md)

#### Day 07 - Linux 핵심 복습

- [핵심 명령어 복습 및 독립 실습](week01-linux/day07-review.md)

#### 공통 학습 자료

- [Linux 누적 명령어 사전](week01-linux/linux-commands.md)
- [장애 원인 분석 및 해결 기록](week01-linux/troubleshooting.md)

### 4. 재현 가능한 실습 환경 (Reproducible Lab Environment)

실습 과정에서 생성한 가상 데이터, 환경 복원 스크립트 및 자동 검증 스크립트를 관리한다.

이를 통해 실습 환경을 복원하고 파일 내용 및 접근 권한이 기존 설정과 일치하는지 검증할 수 있다.

#### Day 04 - 로그 분석 환경 복원

저장소의 최상위 디렉터리에서 다음 명령어를 실행한다.

```bash
cd week01-linux/labs/day04

bash setup.sh

bash verify.sh
```

기본 복원 경로:

```text
~/linux-labs/day04-log-analysis/server
```

주요 검증 항목:

- 가상의 애플리케이션 및 접근 로그 복원
- 로그 분석 보고서 복원
- 실습 파일 24개 무결성 검증
- 기존 실습 환경 덮어쓰기 방지

#### Day 05 - 사용자 및 접근 권한 환경 복원

저장소의 최상위 디렉터리에서 다음 명령어를 실행한다.

실행 전 Day 05 복원 가이드에 명시된 실습 사용자 3명과 그룹 4개가 구성되어 있어야 한다. 관리자 권한을 사용하는 스크립트 및 ACL 메타데이터의 내용도 사전에 검토한다.

```bash
cd week01-linux/labs/day05

RESTORE_PARENT="$(mktemp -d /tmp/day05-restore.XXXXXX)"

chmod 755 "$RESTORE_PARENT"

RESTORE_TARGET="$RESTORE_PARENT/server"

bash setup.sh "$RESTORE_TARGET"

bash verify.sh "$RESTORE_TARGET"
```

주요 검증 결과:

| 검증 항목 | 결과 |
|---|---|
| 실습 파일 | 40개 |
| 실습 디렉터리 | 20개 |
| ACL 메타데이터 | 60개 |
| 사용자별 접근 권한 검사 | 36개 통과 |
| 장애 복구 조건 검사 | 10개 통과 |
| 전체 자동 검증 | 56개 통과 |
| 실패 항목 | 0개 |

작업 디렉터리 및 Git Index를 기반으로 각각 독립적인 실습 환경을 복원하고 자동 검증을 수행하였다.

동일한 Ubuntu 환경에서 기존 실습 계정을 활용하여 검증하였으며 새로운 PC에서 계정을 처음부터 구성하는 과정은 아직 검증하지 않았다.

### 5. 환경 복원 설계 원칙

- 실습 파일과 접근 권한 정보를 별도로 관리한다.
- 기존 실습 환경을 덮어쓰지 않는다.
- SHA-256 해시를 활용하여 파일 내용의 무결성을 확인한다.
- 파일 소유권, ACL 및 특수 권한을 별도로 검증한다.
- 최소 권한 원칙에 따라 사용자별 접근 권한을 구성한다.
- Git에 등록된 파일만으로 환경 복원 가능 여부를 검증한다.

### 6. 포트폴리오 범위 (Portfolio Scope)

본 저장소는 Cloud / Infrastructure Engineer 직무에 필요한 기술 역량을 확보하기 위한 실습 기반 학습 기록이다.

#### 주요 학습 영역

- Linux 시스템 관리
- 파일 시스템 및 설정 파일 관리
- 사용자 및 그룹 관리
- 접근 권한 및 보안 정책 관리
- 로그 분석 및 장애 대응
- Shell Script 기반 자동화
- 실습 환경 복원 및 자동 검증
- Git 기반 기술 문서 및 변경 이력 관리

#### 기록 및 보안 관리 원칙

- 직접 수행한 실습과 검증 결과를 기록한다.
- 장애 발생 현상, 원인, 해결 방법 및 재발 방지 방안을 관리한다.
- 확인된 사실과 추정 원인을 구분한다.
- 실제 사용자 계정, Hostname, 내부 IP 및 인증 정보를 공개하지 않는다.
- 실제 운영 서버 장애와 가상의 실습 장애를 구분한다.
- 모든 업무 데이터는 가상의 실습 데이터를 사용한다.

향후 네트워크, 클라우드 인프라, IaC, 컨테이너, CI/CD 및 모니터링 영역으로 학습 범위를 확장한다.

## Week 02 - Network Fundamentals

| Day | 학습 주제 | 상태 |
|---|---|---|
| 01 | IP 주소 및 네트워크 기본 구조 | 완료 |
| 02 | Subnet 및 CIDR | 완료 |
| 03 | TCP / UDP 및 Port | 완료 |
| 04 | DNS | 완료 |
| 05 | Routing 및 NAT | 완료 |
| 06 | Network Troubleshooting | 완료 |
| 07 | 핵심 복습 및 독립 실습 | 완료 |

### 학습 자료

- [Day 01 - 네트워크 기본 구조](week02-network/day01-network-basics.md)
- [Day 02 - Subnet 및 CIDR](week02-network/day02-subnet-cidr.md)
- [Day 03 - TCP / UDP 및 Port](week02-network/day03-tcp-udp-port.md)
- [Day 04 - DNS](week02-network/day04-dns.md)
- [Day 05 - Routing 및 NAT](week02-network/day05-routing-nat.md)
- [Day 06 - Network Troubleshooting](week02-network/day06-network-troubleshooting.md)
- [Day 07 - Network 핵심 복습 및 독립 실습](week02-network/day07-review.md)
- [Network 누적 명령어 사전](week02-network/network-commands.md)


## Week 03 - Linux Server Operations

| Day | 학습 주제 | 상태 |
|---|---|---|
| 01 | Linux Server Architecture | 완료 |
| 02 | Package Management | 완료 |
| 03 | Systemd & Service | 완료 |
| 04 | Server Configuration | 완료 |
| 05 | Server Logging | 완료 |
| 06 | Server Operations Lab | 완료 |
| 07 | Review | 완료 |

### 학습 자료

- [Day 01 - Linux Server Architecture](week03-linux-server/day01-server-architecture.md)
- [Day 02 - Package Management](week03-linux-server/day02-package-management.md)
- [Day 03 - Systemd & Service](week03-linux-server/day03-systemd-service.md)
- [Day04 - Server Configuration](week03-linux-server/day04-server-configuration.md)
- [Day05 - Server Logging](week03-linux-server/day05-server-logging.md)
- [Day05 - Incident Report](week03-linux-server/labs/day05/incident-report.md)
- [Day06 - Server Operations Lab](week03-linux-server/day06-server-operations.md)
- [Day06 - Incident Report](week03-linux-server/labs/day06/incident-report.md)
- [Day06 - Operations Runbook](week03-linux-server/labs/day06/runbook.md)
- [Day07 - Server Operations Review](week03-linux-server/day07-review.md)
- [SRV-INC-001 - Service Execution Failure](week03-linux-server/labs/day03/incident-analysis.md)
- [Server Command Reference](week03-linux-server/server-commands.md)

## Week04 - Azure Infrastructure

### 학습 현황

| Day | Topic | Status |
|---|---|---|
| 01 | Azure Fundamentals | 완료 |
| 02 | Azure Networking | 완료 |
| 03 | Network Security (NSG) | 완료 |
| 04 | Virtual Machine | 완료 |
| 05 | Server Deployment | 완료 |
| 06 | Infrastructure Operations | 완료 |
| 07 | Review & Cleanup | 예정 |

### 학습 자료

- [Day01 - Azure Fundamentals](week04-azure-infrastructure/day01-azure-fundamentals.md)
- [Day 02 - Azure Virtual Network 및 Subnet](week04-azure-infrastructure/day02-azure-networking.md)
- [Day 03 - Azure Network Security Group](week04-azure-infrastructure/day03-network-security-group.md)
- [Day 04 - Azure Virtual Machine](week04-azure-infrastructure/day04-azure-virtual-machine.md)
- [Day 05 - Server Deployment](week04-azure-infrastructure/day05-server-deployment.md)
- [Day 06 - Infrastructure Operations](week04-azure-infrastructure/day06-infrastructure-operations.md)
- [Azure CLI Commands](week04-azure-infrastructure/azure-commands.md)
- [Troubleshooting Records](week04-azure-infrastructure/troubleshooting.md)
