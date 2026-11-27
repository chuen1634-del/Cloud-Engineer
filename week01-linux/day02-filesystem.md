# Week 01 - Day 02: Linux Filesystem Fundamentals

## 1. Objective

Linux 파일시스템의 구조, 파일 유형, 접근 권한, 심볼릭 링크 및 경로 이동 방식을 이해하고 가상의 서버 운영용 디렉터리 구조를 구성한다.

## 2. Lab Environment

| Component | Specification |
|---|---|
| Host OS | Windows |
| Linux Distribution | Ubuntu 24.04 LTS |
| Virtualization | WSL2 |
| Lab Directory | `~/linux-labs/day02-filesystem/server` |
| Version Control | Git |

## 3. Lab 01 - Root Directory Exploration

### Commands

```bash
cd /
pwd
ls
ls -l
```

### Key Directories

| Directory | Description |
|---|---|
| `/` | 최상위 디렉터리 |
| `/etc` | 시스템 및 서비스 설정 |
| `/home` | 사용자 작업 공간 |
| `/root` | root 사용자 홈 디렉터리 |
| `/var/log` | 시스템 및 서비스 로그 |
| `/usr/bin` | 실행 파일 저장 위치 |
| `/tmp` | 임시 파일 저장 공간 |
| `/proc` | 프로세스 및 커널 정보 |
| `/mnt` | 파일시스템 연결 지점 |

## 4. Lab 02 - File Types and Permissions

### Commands

```bash
ls -ld /etc /home /root /tmp
stat -c '%A %a %n' /etc /root /tmp
```

### Verified Results

```text
drwxr-xr-x 755 /etc
drwx------ 700 /root
drwxrwxrwt 1777 /tmp
```

### Key Learnings

- `d`: Directory
- `-`: Regular File
- `l`: Symbolic Link
- `r`: Read
- `w`: Write
- `x`: Execute or directory traversal
- `t`: Sticky Bit가 적용되고 실행 권한이 있는 상태

Owner, Group, Others에 따라 서로 다른 접근 권한을 부여할 수 있다.

## 5. Lab 03 - Symbolic Links and Executable Paths

### Commands

```bash
ls -ld /bin /usr/bin
readlink /bin
readlink -f /bin
which ls
which cat
which mkdir
which git
```

### Verified Results

| Command | Result |
|---|---|
| `readlink /bin` | `usr/bin` |
| `readlink -f /bin` | `/usr/bin` |
| `which ls` | `/usr/bin/ls` |
| `which cat` | `/usr/bin/cat` |
| `which mkdir` | `/usr/bin/mkdir` |
| `which git` | `/usr/bin/git` |

`/bin`이 `/usr/bin`을 가리키는 심볼릭 링크임을 확인하였다.

## 6. Lab 04 - Absolute and Relative Paths

### Commands and Results

| Command | Result |
|---|---|
| `cd /var/log` | `/var/log` |
| `cd ..` | `/var` |
| `cd log` | `/var/log` |
| `cd /etc` | `/etc` |
| `cd -` | `/var/log` |
| `cd ~` | `/home/<USER>` |
| `cd cloud-engineer-journey` | 프로젝트 디렉터리 |
| `cd ./week01-linux` | Week 01 디렉터리 |

절대 경로와 상대 경로를 활용하여 디렉터리 간 이동을 수행하였다.

## 7. Lab 05 - Hidden Files and Directory Structure

### Lab Directory Setup

```bash
mkdir -p ~/linux-labs/day02-filesystem/server
cd ~/linux-labs/day02-filesystem/server
mkdir config logs data backup
```

### File Creation

```bash
touch config/server.conf
touch config/.hidden.conf
touch logs/access.log
touch data/sample.txt
```

### Hidden File Verification

```bash
ls config
ls -a config
```

### Verified Results

```text
server.conf

.  ..  .hidden.conf  server.conf
```

일반 조회에서는 숨김 파일이 표시되지 않으며 `-a` 옵션을 사용하면 조회할 수 있음을 확인하였다.

## 8. Lab 06 - Tree Structure Verification

### Command

```bash
tree -a
```

### Actual Result

```text
.
├── backup
├── config
│   ├── .hidden.conf
│   └── server.conf
├── data
│   └── sample.txt
└── logs
    └── access.log

5 directories, 4 files
```

가상의 서버 운영 환경에 필요한 하위 디렉터리 4개와 실습 파일 4개를 구성하였다.

## 9. Security Considerations

- 시스템 디렉터리의 접근 권한 및 설정을 변경하지 않았다.
- 별도의 사용자 실습 디렉터리를 사용하였다.
- 실제 서비스 데이터와 인증 정보를 사용하지 않았다.
- 공개 기록에서 회사 PC의 식별 정보를 제거하였다.
- 실습 공간과 GitHub 기록 공간을 분리하였다.

## 10. Key Learnings

- Linux는 `/`를 기준으로 파일시스템을 구성한다.
- 파일 유형과 접근 권한은 `ls -l`을 통해 확인할 수 있다.
- `stat`을 활용하여 숫자 형태의 접근 권한을 확인할 수 있다.
- 심볼릭 링크는 다른 파일이나 디렉터리의 경로를 참조한다.
- 절대 경로와 상대 경로의 차이를 이해하였다.
- 숨김 파일은 접근 권한이 제한된 보안 파일과는 다르다.
- `tree`를 사용하여 디렉터리 계층 구조를 검증할 수 있다.

## 11. Lab Status

| Task | Status |
|---|---|
| Root Directory Exploration | Completed |
| File Types and Permissions | Completed |
| Symbolic Links | Completed |
| Path Navigation | Completed |
| Directory and File Creation | Completed |
| Hidden File Verification | Completed |
| Tree Structure Verification | Completed |

**Day 02 Technical Lab Status: Completed**
