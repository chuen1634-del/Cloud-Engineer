# Week 01 - Command Reference

| No. | Category | Command | Description | Status |
|---|---|---|---|---|
| 1 | Windows | `winver` | Windows 버전 확인 | 미검증 |
| 2 | Windows | `wsl --status` | WSL 상태 확인 | 미검증 |
| 3 | Windows | `wsl --install -d Ubuntu-24.04` | WSL 및 Ubuntu 설치 | 설치 결과 검증 |
| 4 | Windows | `wsl -l -v` | WSL 배포판 목록 확인 | 미검증 |
| 5 | Linux | `whoami` | 현재 사용자 확인 | 완료 |
| 6 | Linux | `cat /etc/os-release` | 운영체제 정보 조회 | 완료 |
| 7 | Linux | `uname -r` | 커널 버전 확인 | 완료 |
| 8 | Linux | `cd ~` | 홈 디렉터리 이동 | 완료 |
| 9 | Linux | `pwd` | 현재 작업 위치 확인 | 완료 |
| 10 | Linux | `wsl.exe -l -v` | Windows WSL 정보 조회 | 완료 |
| 11 | Linux | `sudo apt update` | 패키지 목록 갱신 | 완료 |
| 12 | Linux | `apt list --upgradable` | 업데이트 가능 패키지 조회 | 완료 |
| 13 | Linux | `sudo apt upgrade` | 패키지 업데이트 | 완료 |
| 14 | Linux | `ls` | 디렉터리 내용 조회 | 완료 |
| 15 | Linux | `mkdir cloud-engineer-journey` | 프로젝트 디렉터리 생성 | 완료 |
| 16 | Linux | `cd cloud-engineer-journey` | 프로젝트 디렉터리 이동 | 완료 |
| 17 | Linux | `mkdir -p week01-linux/screenshots` | 상위 및 하위 디렉터리 생성 | 완료 |
| 18 | Linux | `ls -R` | 하위 디렉터리 재귀 조회 | 완료 |
| 19 | Git | `git --version` | Git 버전 확인 | 완료 |
| 20 | Linux | `sudo apt install git` | Git 설치 | 조건부 |
| 21 | Linux | `cd ~/cloud-engineer-journey` | 프로젝트 경로 이동 | 완료 |
| 22 | Git | `git init -b main` | 저장소 초기화 | 초기화 결과 확인 |
| 23 | Git | `git config --local user.name` | 저장소 작성자 이름 설정 및 조회 | 미검증 |
| 24 | Git | `git config --local user.email` | 저장소 작성자 이메일 설정 및 조회 | 미검증 |
| 25 | Linux | `ls -la` | 숨김 파일 포함 상세 조회 | 미검증 |
| 26 | Git | `git status` | 저장소 변경 상태 확인 | 완료 |
| 27 | Git | `git config --local --list` | 저장소 설정 조회 | 미검증 |
| 28 | Linux | `nano --version` | nano 버전 확인 | 실습 예정 |
| 29 | Linux | `sudo apt install nano` | nano 설치 | 조건부 |
| 30 | Linux | `nano README.md` | README 문서 생성 및 편집 | 실습 예정 |
| 31 | Linux | `ls -l` | 파일 상세 정보 조회 | 실습 예정 |
| 32 | Linux | `cat README.md` | README 내용 확인 | 실습 예정 |
| 33 | Linux | `nano week01-linux/day01-ubuntu-setup.md` | 일자별 실습 문서 작성 | 실습 예정 |
| 34 | Linux | `nano week01-linux/linux-commands.md` | 명령어 사전 작성 | 실습 예정 |

## Git Commit, Remote and Push

| Command | Description | Lab |
|---|---|---|
| `git add FILE` | 지정한 파일을 Staging Area에 등록 | Part 6 |
| `git add .` | 현재 디렉터리 아래 변경사항 일괄 등록 | 참고 |
| `git diff --cached --stat` | Staging Area 변경사항 요약 확인 | Part 6 |
| `git diff --cached` | Commit 예정 변경사항 상세 확인 | Part 6 |
| `git commit -m "MESSAGE"` | 메시지와 함께 변경 이력 저장 | Part 6 |
| `git log --oneline` | Commit 이력 한 줄씩 조회 | Part 6 |
| `git status` | Git 저장소 변경 상태 확인 | Part 6 |
| `git remote -v` | 원격 저장소 및 주소 확인 | Part 7 |
| `git remote add origin URL` | 원격 저장소 등록 | Part 7 |
| `git remote set-url origin URL` | 기존 원격 저장소 주소 변경 | 참고 |
| `git log --format=fuller` | Commit 작성자 및 시간 확인 | Part 8 |
| `git log -p --all` | 전체 참조의 Commit 변경 내용 확인 | Part 8 |
| `git push -u origin main` | 원격 저장소로 Commit 전송 및 추적 관계 설정 | Part 8 |
| `git rev-parse HEAD` | 현재 로컬 Commit ID 확인 | Part 8 |
| `git ls-remote origin refs/heads/main` | 원격 main Branch의 Commit ID 확인 | Part 8 |
