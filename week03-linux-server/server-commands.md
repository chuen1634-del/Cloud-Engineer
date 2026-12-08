# Linux Server Operations - Command Reference

## Day 01. Linux Server Architecture

### 1. 운영체제 및 Kernel

| 명령어 | 설명 |
|---|---|
| cat /etc/os-release | 운영체제 정보 조회 |
| uname -r | Kernel Release 확인 |
| uname -m | CPU Architecture 확인 |
| nproc | 사용 가능한 논리 CPU 수 조회 |

### 2. 시스템 리소스

| 명령어 | 설명 |
|---|---|
| free -h | 메모리 및 Swap 상태 조회 |
| df -h / | Root 파일 시스템 사용량 조회 |
| uptime | 시스템 가동 시간 및 Load Average 조회 |

### 3. Process 관리

| 명령어 | 설명 |
|---|---|
| ps -p 1 -o pid,comm,args | PID 1 프로세스 상세 조회 |
| pgrep -af "pattern" | 전체 명령행 기준 프로세스 검색 |

### 4. systemd 및 Service 관리

| 명령어 | 설명 |
|---|---|
| systemctl --version | systemd 버전 조회 |
| systemctl is-system-running | 시스템 운영 상태 조회 |
| systemctl list-units | Unit 목록 조회 |
| systemctl list-units --type=service --state=running --no-pager | 실행 중인 서비스 조회 |
| systemctl list-units --type=service --state=failed --no-pager | 실패 상태 서비스 조회 |
| systemctl status SERVICE --no-pager | 서비스 상세 상태 조회 |
| systemctl is-active SERVICE | 현재 서비스 활성 상태 조회 |
| systemctl is-enabled SERVICE | 서비스 자동 시작 관련 설정 조회 |

### 5. 주요 옵션

| 옵션 | 의미 |
|---|---|
| -h | 사람이 읽기 쉬운 단위로 출력 |
| -p | ps에서 특정 PID 지정 |
| -o | ps에서 출력 항목 지정 |
| -a | pgrep에서 PID 및 전체 명령행 출력 |
| -f | pgrep에서 전체 명령행 기준 검색 |
| --type=service | Service Unit으로 조회 범위 제한 |
| --state=running | 실행 중인 Unit 조회 |
| --state=failed | 실패한 Unit 조회 |
| --no-pager | 별도 페이지 뷰어 없이 출력 |

### 6. 주요 상태값

| 상태 | 의미 |
|---|---|
| running | 실행 중 또는 시스템 정상 운영 상태 |
| active | 서비스 활성 상태 |
| inactive | 서비스 비활성 상태 |
| failed | 서비스 실행 실패 상태 |
| degraded | 하나 이상의 Unit 실패 상태 |
| enabled | 자동 시작 관련 설정 존재 |
| disabled | 직접적인 자동 시작 설정 없음 |
| static | 일반적인 enable 대상이 아닌 Unit |
| masked | Unit 시작이 차단된 상태 |
