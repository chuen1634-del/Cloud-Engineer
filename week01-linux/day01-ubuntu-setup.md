# Week 01 - Day 01: Linux Environment Setup

## 1. Objective

Windows 환경에서 WSL2 기반 Ubuntu 실습 환경을 구축하고 Linux 및 Git의 기본 사용 방법을 학습한다.

## 2. Environment

| Component | Specification |
|---|---|
| Host OS | Windows |
| Linux Distribution | Ubuntu 24.04.5 LTS |
| Virtualization | WSL2 |
| Git Version | 2.43.0 |
| Default Branch | main |

## 3. Lab 01 - System Verification

| Command | Purpose | Result |
|---|---|---|
| `whoami` | 현재 사용자 확인 | Success |
| `cat /etc/os-release` | 운영체제 정보 확인 | Ubuntu 24.04.5 LTS |
| `uname -r` | Linux 커널 확인 | WSL2 Kernel |
| `cd ~` | 사용자 홈 디렉터리 이동 | Success |
| `pwd` | 현재 작업 위치 확인 | `/home/<USER>` |
| `wsl.exe -l -v` | WSL 버전 확인 | Version 2 |

## 4. Lab 02 - Package Management

```bash
sudo apt update
apt list --upgradable
sudo apt upgrade
apt list --upgradable
```

Final Result:

```text
Listing... Done
```

업데이트 가능한 패키지가 표시되지 않는 것을 확인하였다.

## 5. Lab 03 - Directory Setup

```bash
cd ~
mkdir cloud-engineer-journey
cd cloud-engineer-journey
mkdir -p week01-linux/screenshots
ls -R
```

Verified Directory Structure:

```text
cloud-engineer-journey/
└── week01-linux/
    └── screenshots/
```

## 6. Lab 04 - Git Initialization

```bash
git --version
git init -b main
git status
```

Verified Result:

```text
git version 2.43.0

On branch main

No commits yet

nothing to commit
```

Git 설치 및 로컬 Repository 초기화 상태를 확인하였다.

## 7. Key Learnings

- Windows와 Linux 파일시스템의 차이를 이해하였다.
- WSL2 기반 Linux 환경을 구축하고 시스템 정보를 확인하였다.
- APT를 이용한 패키지 목록 갱신과 업데이트를 수행하였다.
- Linux 명령어를 활용하여 실습 디렉터리를 생성하였다.
- Git Repository의 초기 상태를 확인하였다.

## 8. Security

Hostname, 사용자 계정, 이메일, IP 주소 등 식별 가능한 정보는 공개 기록에서 제거하거나 마스킹한다.

## 9. Lab Status

- WSL2 and Ubuntu Setup: Completed
- System Verification: Completed
- Package Management: Completed
- Directory Setup: Completed
- Git Initialization: Completed
- Git Commit: Completed
- GitHub Push: Completed

## 10. Lab 05 - Git Commit

### Commands

```bash
git add README.md
git add week01-linux/day01-ubuntu-setup.md
git add week01-linux/linux-commands.md
git diff --cached --stat
git diff --cached
git commit -m "docs: initialize cloud engineering lab and Ubuntu environment"
git log --oneline
git status
```

### Verified Result

- Initial Commit: 4ffb0e5
- Branch: main
- Working Tree: Clean
- Local Commit: Completed

## 11. Lab 06 - Remote Repository

### Commands

```bash
git remote add origin https://github.com/<GITHUB_USERNAME>/Cloud-Engineer.git
git remote -v
```

### Verified Result

- Remote Repository: Cloud-Engineer
- Remote Name: origin
- Fetch URL: Configured
- Push URL: Configured

Local Repository와 Remote Repository의 연결 정보를 정상적으로 설정하였다.

## 12. Troubleshooting

Linux Shell에 실행 결과를 명령어로 입력하여 발생한 오류를 해결하였다.

상세 내용: [Troubleshooting Log](troubleshooting.md)

## 13. Lab 07 - Git Merge and GitHub Push

### Objective

Local Repository와 Remote Repository의 변경 이력을 통합하고 GitHub에 실습 결과를 저장한다.

### Commands

```bash
git fetch origin
git log --oneline --graph --all
git ls-tree -r --name-only origin/main
git merge origin/main --allow-unrelated-histories
git checkout --ours README.md
git add README.md
git commit -m "merge: integrate remote repository and resolve README conflict"
git push -u origin main
git status
git rev-parse HEAD
git ls-remote origin refs/heads/main
```

### Verified Results

| Item | Result |
|---|---|
| Remote Repository | Cloud-Engineer |
| Branch | main |
| Merge Commit | 13c5703 |
| Commit History | 4 commits preserved |
| GitHub Push | Success |
| Working Tree | Clean |
| Local and Remote Commit | Matched |
| Credential Rotation | Completed (user confirmed) |

### Troubleshooting

- Linux Shell command error
- GitHub authentication failure
- Non-fast-forward push rejection
- README.md merge conflict
- Credential exposure and rotation

Details: [Troubleshooting Log](troubleshooting.md)

## 14. Final Summary

Windows 환경에서 WSL2 기반 Ubuntu Linux 실습 환경을 구축하였다.

Linux 시스템 정보 확인, 패키지 관리, 디렉터리 구성, Git 버전 관리, 원격 저장소 연결 및 GitHub Push를 수행하였다.

Git 인증 오류와 Commit 이력 충돌을 분석하고 기존 변경 이력을 보존하면서 문제를 해결하였다.

Local 및 Remote Commit ID가 일치하는 것을 확인하여 첫 번째 GitHub Push를 검증하였다.

**Day 01 Technical Lab Status: Completed**
