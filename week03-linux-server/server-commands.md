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

## Day 02. Package Management

### 1. 패키지 관리 도구 및 Repository

| 명령어 | 설명 |
|---|---|
| apt --version | APT 버전 확인 |
| dpkg --version | dpkg 버전 확인 |
| dpkg --print-architecture | 패키지 아키텍처 확인 |
| ls -l /etc/apt/sources.list.d/ | 저장소 설정 파일 조회 |
| cat /etc/apt/sources.list.d/ubuntu.sources | Ubuntu 저장소 설정 확인 |

### 2. APT 패키지 관리

| 명령어 | 설명 |
|---|---|
| sudo apt update | 패키지 목록 갱신 |
| sudo apt upgrade | 설치된 패키지 업데이트 |
| apt list --upgradable | 업데이트 가능 패키지 조회 |
| apt search PACKAGE | 패키지 검색 |
| apt show PACKAGE | 패키지 상세 정보 조회 |
| apt policy PACKAGE | 설치 및 후보 버전 조회 |
| apt depends PACKAGE | 직접 의존성 조회 |
| sudo apt install PACKAGE | 패키지 설치 |
| sudo apt remove PACKAGE | 패키지 제거 |
| sudo apt purge PACKAGE | 패키지 및 관련 설정 제거 |
| sudo apt autoremove | 불필요한 자동 설치 의존성 제거 |

### 3. 설치 및 삭제 시뮬레이션

| 명령어 | 설명 |
|---|---|
| apt -s install PACKAGE | 설치 영향도 사전 확인 |
| apt -s remove PACKAGE | 삭제 영향도 사전 확인 |
| apt -s purge PACKAGE | 설정 포함 삭제 사전 확인 |
| apt -s autoremove | 불필요한 의존성 제거 사전 확인 |

### 4. dpkg 설치 상태 관리

| 명령어 | 설명 |
|---|---|
| dpkg -l PACKAGE | 설치 상태 및 버전 조회 |
| dpkg -L PACKAGE | 패키지가 설치한 파일 조회 |
| dpkg -S FILE | 파일의 소속 패키지 검색 |
| command -v COMMAND | 명령어 실행 경로 확인 |

### 5. 주요 패키지 상태

| 상태 | 의미 |
|---|---|
| ii | 정상 설치 상태 |
| rc | 제거 후 설정 파일 잔존 |
| iU | 패키지 압축 해제 후 설정 미완료 |
| iF | 패키지 설정 미완료 상태 |

### 6. jq JSON 데이터 처리

| 명령어 | 설명 |
|---|---|
| `jq '.' inventory.json` | JSON 전체 조회 |
| `jq '.status' inventory.json` | 특정 필드 조회 |
| `jq '.inventory \| length' inventory.json` | 배열 항목 수 계산 |
| `jq '[.inventory[].quantity] \| add' inventory.json` | 재고 수량 합계 계산 |
| `jq '.inventory[] \| select(.quantity >= 150)' inventory.json` | 조건에 맞는 항목 조회 |

### 7. 패키지 로그 관리

| 로그 파일 | 설명 |
|---|---|
| /var/log/apt/history.log | APT 작업 이력 |
| /var/log/dpkg.log | 패키지 설치 및 상태 변경 이력 |

### 8. 주요 옵션

| 옵션 | 의미 |
|---|---|
| -s | 실제 변경 없이 시뮬레이션 |
| -y | 확인 질문에 자동 동의 |
| -l | dpkg 패키지 상태 조회 |
| -L | dpkg 설치 파일 목록 조회 |
| -S | dpkg 파일 소속 패키지 검색 |
