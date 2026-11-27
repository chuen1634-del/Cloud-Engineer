# Week 01 - Linux Command Reference

실습 명령어와 참고 명령어를 기능별로 분류한다. 완료 상태는 확인된 실행 결과 및 실습 보고를 기준으로 한다.

## 01. Windows & WSL

| Command | Description | Status |
|---|---|---|
| `winver` | Windows 버전 확인 | 참고 |
| `wsl` | 기본 Linux 배포판 실행 | 안내 |
| `wsl --status` | WSL 상태 확인 | 참고 |
| `wsl --install -d Ubuntu-24.04` | Ubuntu 24.04 설치 | 설치 결과 확인 |
| `wsl -d Ubuntu-24.04` | 지정한 Linux 배포판 실행 | 안내 |
| `wsl -l -v` | WSL 배포판 및 버전 조회 | 참고 |
| `wsl.exe -l -v` | Ubuntu에서 Windows WSL 정보 조회 | 완료 |

## 02. Linux System

| Command | Description | Status |
|---|---|---|
| `whoami` | 현재 로그인 사용자 확인 | 완료 |
| `cat /etc/os-release` | 운영체제 정보 조회 | 완료 |
| `uname -r` | Linux Kernel 버전 조회 | 완료 |
| `hostname` | 시스템 Hostname 확인 | 완료 |
| `exit` | 현재 Shell 종료 | 참고 |

## 03. Package Management

| Command | Description | Status |
|---|---|---|
| `sudo apt update` | 패키지 목록 갱신 | 완료 |
| `apt list --upgradable` | 업데이트 가능 패키지 조회 | 완료 |
| `sudo apt upgrade` | 설치된 패키지 업데이트 | 완료 |
| `sudo apt install git` | Git 패키지 설치 | 조건부 |
| `sudo apt install nano` | nano 편집기 설치 | 조건부 |

## 04. Filesystem & Editor

| Command | Description | Status |
|---|---|---|
| `cd ~` | 홈 디렉터리 이동 | 완료 |
| `pwd` | 현재 작업 경로 확인 | 완료 |
| `ls` | 파일 및 디렉터리 조회 | 완료 |
| `ls -l` | 상세 정보 조회 | 실습 안내 |
| `ls -la` | 숨김 파일 포함 상세 조회 | 실습 안내 |
| `ls -R` | 하위 디렉터리 재귀 조회 | 완료 |
| `mkdir DIRECTORY` | 디렉터리 생성 | 완료 |
| `mkdir -p PATH` | 상위 및 하위 디렉터리 생성 | 완료 |
| `cd DIRECTORY` | 지정한 디렉터리 이동 | 완료 |
| `cat FILE` | 파일 내용 출력 | 실습 안내 |
| `nano FILE` | 파일 생성 및 편집 | 완료 |
| `nano --version` | nano 버전 확인 | 실습 안내 |

## 05. Git Initialization & Configuration

| Command | Description | Status |
|---|---|---|
| `git --version` | Git 버전 확인 | 완료 |
| `git init -b main` | main Branch로 저장소 초기화 | 완료 |
| `git config --local user.name` | 저장소 작성자 이름 설정 및 조회 | 설정 결과 확인 |
| `git config --local user.email` | 저장소 작성자 이메일 설정 및 조회 | 설정 결과 확인 |
| `git config --local --list` | 로컬 Git 설정 조회 | 실습 안내 |
| `git status` | Git 저장소 상태 확인 | 완료 |

## 06. Git Staging & Commit

| Command | Description | Status |
|---|---|---|
| `git add FILE` | 지정한 파일을 Staging Area에 등록 | 완료 |
| `git add .` | 현재 경로 아래 변경사항 일괄 등록 | 참고 |
| `git diff --cached` | Commit 대상 변경 내용 확인 | 실습 안내 |
| `git diff --cached --stat` | Commit 대상 변경사항 요약 | 실습 안내 |
| `git commit -m "MESSAGE"` | 변경 이력 저장 | 완료 |
| `git log --oneline` | Commit 이력 간략 조회 | 완료 |
| `git rm --cached FILE` | 파일을 유지하면서 Git 인덱스에서 제거 | 참고 |

## 07. Remote Repository

| Command | Description | Status |
|---|---|---|
| `git remote -v` | 등록된 원격 저장소 조회 | 완료 |
| `git remote add origin URL` | 원격 저장소 등록 | 연결 결과 확인 |
| `git remote set-url origin URL` | 원격 저장소 주소 수정 | 참고 |
| `git fetch origin` | 원격 변경 이력 가져오기 | 완료 |
| `git pull` | 원격 변경 이력 가져오기 및 통합 | 참고 |
| `git push -u origin main` | 원격 전송 및 Upstream 설정 | 완료 |
| `git push` | 추적 중인 원격 Branch로 전송 | 실습 예정 |

## 08. Merge & Troubleshooting

| Command | Description | Status |
|---|---|---|
| `git log --oneline --graph --all` | Commit 및 Branch 관계 조회 | 완료 |
| `git ls-tree -r --name-only origin/main` | 원격 추적 Branch의 파일 목록 조회 | 완료 |
| `git show HEAD:README.md` | 현재 Commit의 README 조회 | 실습 안내 |
| `git show origin/main:README.md` | 원격 README 조회 | 실습 안내 |
| `git merge origin/main --allow-unrelated-histories` | 독립적인 Commit 이력 병합 | 완료 |
| `git checkout --ours README.md` | 충돌 파일의 로컬 버전 선택 | 해결 결과 확인 |
| `git checkout --theirs README.md` | 충돌 파일의 병합 대상 버전 선택 | 참고 |
| `git merge --abort` | 진행 중인 병합 취소 | 참고 |

## 09. Security & Verification

| Command | Description | Status |
|---|---|---|
| `git log --format=fuller` | Commit 작성자 정보 확인 | 완료 |
| `git log -p --all` | Commit 변경 내용 조회 | 완료 |
| `git --no-pager log -p --all` | 페이지 제한 없이 변경 이력 조회 | 실습 안내 |
| `git grep -in -e "$(whoami)" -e "$(hostname)" HEAD` | 최신 Commit의 시스템 식별 정보 검색 | 완료 |
| `git rev-parse HEAD` | 로컬 Commit ID 확인 | 완료 |
| `git ls-remote origin refs/heads/main` | 원격 main Commit ID 조회 | 완료 |



## 10. Day 02 - Linux Filesystem Fundamentals

| No. | Command | Description | Status |
|---|---|---|---|
| 1 | `cd /` | 최상위 디렉터리로 이동 | 완료 |
| 2 | `cd /var/log` | 절대 경로를 이용한 로그 디렉터리 이동 | 완료 |
| 3 | `cd ..` | 상위 디렉터리로 이동 | 완료 |
| 4 | `cd -` | 직전 작업 디렉터리로 이동 | 완료 |
| 5 | `cd ./DIRECTORY` | 현재 경로를 기준으로 디렉터리 이동 | 완료 |
| 6 | `ls -ld PATH` | 디렉터리 자체의 상세 정보 조회 | 완료 |
| 7 | `ls -a` | 숨김 항목을 포함한 전체 목록 조회 | 완료 |
| 8 | `ls -A` | 숨김 항목 포함, 현재·상위 디렉터리 항목 제외 | 실습 안내 |
| 9 | `readlink PATH` | 심볼릭 링크에 저장된 대상 경로 확인 | 완료 |
| 10 | `readlink -f PATH` | 심볼릭 링크를 해석한 절대 경로 확인 | 완료 |
| 11 | `which COMMAND` | PATH에서 실행 파일 위치 검색 | 완료 |
| 12 | `stat -c '%A %a %n' PATH` | 문자 권한, 숫자 권한, 파일 이름 조회 | 완료 |
| 13 | `mkdir DIR1 DIR2` | 여러 디렉터리 동시 생성 | 완료 |
| 14 | `touch FILE` | 빈 파일 생성 또는 기존 파일 시간 정보 갱신 | 완료 |
| 15 | `tree --version` | tree 버전 확인 | 실습 안내 |
| 16 | `sudo apt install tree` | tree 패키지 설치 | 조건부 |
| 17 | `tree` | 파일 및 디렉터리 계층 구조 조회 | 실습 안내 |
| 18 | `tree -a` | 숨김 파일을 포함한 계층 구조 조회 | 완료 |
| 19 | `tree -d` | 디렉터리만 계층 구조로 조회 | 실습 안내 |
| 20 | `tree -L 2` | 최대 2단계 깊이까지 계층 구조 조회 | 참고 |

## 11. Day 03 - Linux File Operations

### 11.1 File Creation and Identification

| Command | Description | Status |
|---|---|---|
| `echo STRING` | 문자열 출력 | 완료 |
| `echo STRING > FILE` | 출력 결과로 파일 내용 덮어쓰기 | 완료 |
| `echo STRING >> FILE` | 기존 파일에 출력 결과 추가 | 완료 |
| `file PATH` | 파일 유형 확인 | 완료 |
| `ls -lh` | 읽기 쉬운 단위로 파일 상세 정보 출력 | 완료 |
| `wc -l FILE` | 줄바꿈 문자 수 확인 | 완료 |
| `wc -c FILE` | 파일 바이트 수 확인 | 완료 |

### 11.2 File Copy and Integrity

| Command | Description | Status |
|---|---|---|
| `cp SRC DEST` | 파일 복사 | 완료 |
| `cp -p SRC DEST` | 접근 권한 및 시간 등 속성 보존 복사 | 완료 |
| `cp -r SRC DEST` | 디렉터리 재귀 복사 | 완료 |
| `cp -i SRC DEST` | 덮어쓰기 전 확인 | 개별 실행 미검증 |
| `cp -n SRC DEST` | 기존 파일 덮어쓰기 방지 | 참고 |
| `cp -a SRC DEST` | 속성 보존 및 재귀 복사 | 참고 |
| `cp -ip SRC DEST` | 덮어쓰기 확인 및 속성 보존 복사 | 복구 실습 적용 |
| `cp -ipv SRC DEST` | 속성 보존 복사, 확인 및 결과 출력 | 복구 실습 적용 |
| `diff FILE1 FILE2` | 파일 내용 비교 | 실습 |
| `diff -r DIR1 DIR2` | 디렉터리 재귀 비교 | 완료 |
| `diff -u FILE1 FILE2` | Unified Diff 형식으로 비교 | 완료 |
| `sha256sum FILE` | SHA-256 해시값 계산 | 완료 |
| `echo $?` | 직전 명령어의 종료 상태 확인 | 완료 |
| `stat -c '%n \| %a \| %y' PATH` | 이름, 숫자 권한 및 수정 시간 확인 | 완료 |

### 11.3 File Move and Rename

| Command | Description | Status |
|---|---|---|
| `mv SRC DEST` | 파일 및 디렉터리 이동·이름 변경 | 완료 |
| `mv -i SRC DEST` | 이동 시 덮어쓰기 전 확인 | 최종 상태 확인 |
| `mv -n SRC DEST` | 기존 파일 덮어쓰기 방지 | 참고 |
| `mv -v SRC DEST` | 이동 결과 상세 출력 | 참고 |
| `mv -T SRC DEST` | 목적지를 일반 대상으로 처리 | 참고 |
| `mv -ivT SRC DEST` | 덮어쓰기 확인, 결과 출력 및 목적지 직접 지정 | 해결 결과 확인 |

### 11.4 File and Directory Deletion

| Command | Description | Status |
|---|---|---|
| `rm FILE` | 파일 삭제 | 참고 |
| `rm -i FILE` | 삭제 전 사용자 확인 | 실습 안내 |
| `rm -v FILE` | 삭제 결과 출력 | 실습 안내 |
| `rm -iv FILE` | 삭제 전 확인 및 결과 출력 | 실습 안내 |
| `rmdir DIR` | 빈 디렉터리 삭제 | 실습 안내 |
| `rmdir -v DIR` | 빈 디렉터리 삭제 및 결과 출력 | 실습 안내 |
| `rm -r DIR` | 하위 항목 재귀 삭제 | 참고 |
| `rm -riv DIR` | 재귀 삭제, 사용자 확인 및 결과 출력 | 최종 상태 확인 |
| `rm -f FILE` | 확인 없이 파일 삭제 | 참고 |
| `rm -rf DIR` | 강제 재귀 삭제 | 참고·실행하지 않음 |

### 11.5 Disk Usage Analysis

| Command | Description | Status |
|---|---|---|
| `df -h` | 전체 파일시스템 용량 확인 | 실습 안내 |
| `df -h PATH` | 지정 경로의 파일시스템 용량 확인 | 실습 안내 |
| `df -hT PATH` | 파일시스템 용량 및 유형 확인 | 완료 |
| `du -h PATH` | 읽기 쉬운 단위로 디스크 사용량 확인 | 완료 |
| `du -sh PATH` | 대상 전체 디스크 사용량 확인 | 완료 |
| `du -b FILE` | 논리적 파일 크기를 바이트 단위로 조회 | 완료 |
| `du -h --max-depth=1 .` | 현재 및 하위 1단계 디렉터리 사용량 확인 | 완료 |
| `stat -c '%s %b %B' FILE` | 논리적 크기, 할당 블록 수, 표시 단위 확인 | 완료 |
| `sort -h` | 용량 단위를 고려한 정렬 | 실습 안내 |
| `sort -hr` | 용량 단위 기준 내림차순 정렬 | 완료 |
| `COMMAND1 \| COMMAND2` | 앞 명령어의 표준 출력을 다음 명령어에 전달 | 완료 |

### 11.6 Configuration Validation

| Command | Description | Status |
|---|---|---|
| `grep -n PATTERN FILE` | 패턴 검색 및 줄 번호 출력 | 완료 |
| `grep -nE PATTERN FILE` | 확장 정규표현식 검색 | 완료 |
| `grep -n '^SERVER_PORT=' FILE` | SERVER_PORT로 시작하는 설정값 검색 | 완료 |
| `grep -nE '^SERVER_PORT=[0-9]+$' FILE` | 포트 설정의 숫자 형식 확인 | 완료 |

### 11.7 Exit Status Reference

| Exit Status | diff | grep |
|---|---|---|
| 0 | 차이 없음 | 검색 조건 일치 |
| 1 | 차이 존재 | 검색 조건 불일치 |
| 2 | 비교 오류 | 검색 오류 |

Status는 전달받은 실제 실행 결과를 기준으로 구분하였다. 개별 실행 로그가 없는 명령어는 실습 안내, 최종 상태 확인 또는 참고로 분류하였다.
