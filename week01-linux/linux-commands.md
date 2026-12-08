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

## 12. Day 04 - Linux Log Analysis

### 12.1 File Content Inspection

| Command | Description |
|---|---|
| `cat -n FILE` | 모든 줄에 줄 번호 표시 |
| `cat -b FILE` | 비어 있지 않은 줄에 번호 표시 |
| `less FILE` | 페이지 단위 파일 탐색 |
| `less -N FILE` | 줄 번호 포함 파일 탐색 |
| `more FILE` | 페이지 단위 파일 조회 |
| `head FILE` | 처음 10줄 출력 |
| `head -n N FILE` | 처음 N줄 출력 |
| `tail FILE` | 마지막 10줄 출력 |
| `tail -n N FILE` | 마지막 N줄 출력 |
| `head -n 10 FILE \| tail -n 5` | 6~10번째 줄 추출 |

Heredoc: 여러 줄의 데이터를 한 번에 명령어 입력으로 전달하는 Shell 문법.

### 12.2 Real-time Log Monitoring

| Command | Description |
|---|---|
| `tail -f FILE` | 기존 파일의 추가 내용 추적 |
| `tail -F FILE` | 파일 이름 기준 추적 및 재시도 |
| `tail -n 0 -f FILE` | 새로 추가되는 내용만 추적 |
| `ls -i FILE` | Inode 번호 확인 |
| `ls -li FILE` | Inode 및 상세 파일 정보 확인 |
| `Ctrl + C` | 실행 중인 작업에 SIGINT 전달 |

### 12.3 Pattern Search

| Command | Description |
|---|---|
| `grep -i PATTERN FILE` | 대소문자 구분 없이 검색 |
| `grep -c PATTERN FILE` | 일치하는 줄 수 출력 |
| `grep -v PATTERN FILE` | 일치하지 않는 줄 출력 |
| `grep -vc PATTERN FILE` | 일치하지 않는 줄 수 출력 |
| `grep -Ec PATTERN FILE` | 확장 정규표현식 일치 줄 수 |
| `grep -F PATTERN FILE` | 일반 문자열 검색 |
| `grep -Hn PATTERN FILE` | 파일명 및 줄 번호 포함 검색 |
| `grep -A N PATTERN FILE` | 검색 결과 이후 N줄 포함 |
| `grep -B N PATTERN FILE` | 검색 결과 이전 N줄 포함 |
| `grep -C N PATTERN FILE` | 검색 결과 앞뒤 N줄 포함 |
| `grep PATTERN FILE > OUTPUT` | 검색 결과 파일 저장 |

### 12.4 Regular Expression

| Pattern | Description |
|---|---|
| `^` | 줄 시작 |
| `$` | 줄 끝 |
| `.` | 임의의 문자 한 개 |
| `[0-9]` | 숫자 한 자리 |
| `[45]` | 4 또는 5 |
| `*` | 앞 패턴 0회 이상 반복 |
| `+` | 앞 패턴 1회 이상 반복 |
| `{2}` | 앞 패턴 정확히 2회 반복 |
| `{1,3}` | 앞 패턴 1~3회 반복 |
| `\|` | 확장 정규표현식 OR |
| `()` | 확장 정규표현식 그룹화 |
| `\.` | 실제 마침표 문자 |

### 12.5 File and Directory Search

| Command | Description |
|---|---|
| `find PATH` | 지정 경로부터 재귀 검색 |
| `find . -type f` | 일반 파일 검색 |
| `find . -type d` | 디렉터리 검색 |
| `find . -type l` | 심볼릭 링크 검색 |
| `find . -name PATTERN` | 파일 이름 검색 |
| `find . -iname PATTERN` | 대소문자 구분 없는 이름 검색 |
| `find . -maxdepth N` | 검색 깊이 제한 |
| `find . -size +1000c` | 1000바이트 초과 파일 검색 |
| `find . -size -100c` | 100바이트 미만 파일 검색 |
| `find . -empty` | 빈 파일 및 디렉터리 검색 |
| `find . -mtime -1` | 최근 24시간 이내 수정 파일 검색 |
| `find . -mmin -60` | 최근 60분 이내 수정 파일 검색 |
| `find . -printf FORMAT` | 지정 형식으로 결과 출력 |
| `find . -exec COMMAND {} \;` | 검색 결과별 명령어 실행 |
| `-o` | OR 검색 조건 |
| `!` | NOT 검색 조건 |

### 12.6 Data Processing

| Command | Description |
|---|---|
| `cut -d ' ' -f 6 FILE` | 공백 기준 여섯 번째 필드 추출 |
| `cut -d ':' -f 3- FILE` | 세 번째 필드부터 마지막까지 추출 |
| `sort` | 문자열 정렬 |
| `sort -n` | 숫자 기준 정렬 |
| `sort -r` | 역순 정렬 |
| `sort -nr` | 숫자 기준 내림차순 정렬 |
| `sort -k4,4nr` | 네 번째 필드 기준 숫자 내림차순 |
| `sort -k1,1 -k2,2` | 첫 번째 및 두 번째 필드 순차 정렬 |
| `uniq` | 인접 중복 줄 제거 |
| `uniq -c` | 동일한 줄의 개수 집계 |
| `uniq -d` | 중복된 줄의 대표값 출력 |
| `uniq -u` | 한 번만 등장한 줄 출력 |
| `printf` | 지정 형식으로 출력 |

### 12.7 AWK

| Expression | Description |
|---|---|
| `$0` | 현재 줄 전체 |
| `$1` | 첫 번째 필드 |
| `$NF` | 마지막 필드 |
| `NF` | 현재 줄의 필드 수 |
| `NR` | 처리한 전체 레코드 수 |
| `awk '{print $6}' FILE` | 여섯 번째 필드 출력 |
| `awk '$6 == 500' FILE` | 상태 코드 500 검색 |
| `awk 'END {print NR}' FILE` | 전체 레코드 수 출력 |
| `variable++` | 변수값 1 증가 |
| `total+=value` | 변수 누적 합산 |
| `sub(/ms$/, "", value)` | 문자열 끝의 ms 제거 |
| `requests[$5]++` | 연관 배열 기반 요청 경로별 집계 |
| `for (key in array)` | 연관 배열 순회 |

### 12.8 File Editing and Masking

| Command | Description |
|---|---|
| `sed 's/OLD/NEW/' FILE` | 각 줄의 첫 번째 일치 문자열 치환 |
| `sed 's/OLD/NEW/g' FILE` | 각 줄의 모든 일치 문자열 치환 |
| `sed -i` | 파일에 변경사항 적용 |
| `sed -i.bak` | 백업 생성 후 파일 변경 |
| `sed -e` | 여러 편집 명령 적용 |
| `sed -E` | 확장 정규표현식 사용 |
| `sed -n '1,5p' FILE` | 처음 5줄 출력 |
| `sed -n '/ERROR/p' FILE` | ERROR 포함 줄 출력 |
| `sed '/INFO/d' FILE` | INFO 포함 줄을 제외하고 출력 |
| `sha256sum -c FILE` | 저장된 해시 기준 무결성 검증 |

### 12.9 Shell Fundamentals

- Pipe: 앞 명령어의 표준 출력을 다음 명령어로 전달.
- Process Substitution: 명령어의 출력을 파일처럼 전달.
- Command Group: 여러 명령어의 출력을 하나로 묶어 처리.
- Line Continuation: 줄 끝 역슬래시를 이용한 명령어 연결.
- PS2: 명령어 추가 입력을 기다리는 보조 프롬프트.

### Verification Note

위 목록은 Day 04에서 학습 및 안내한 명령어의 참조 사전이다.

실제 검증 결과와 개별 실행 증빙의 확보 여부는 day04-log-analysis.md에 구분하여 기록한다.

### 12.10 Shell Script and Reproducibility

| Command | Description |
|---|---|
| `bash SCRIPT` | Bash 스크립트 실행 |
| `bash -n SCRIPT` | 스크립트 실행 없이 문법 검사 |
| `chmod +x FILE` | 실행 권한 부여 |
| `set -euo pipefail` | 스크립트 오류 처리 강화 |
| `mktemp -d` | 임시 디렉터리 생성 |
| `cp -R SRC DEST` | 디렉터리 및 하위 파일 복사 |
| `find . -type f -print0` | 파일 경로를 NULL 문자로 구분하여 출력 |
| `sort -z` | NULL 문자로 구분된 데이터 정렬 |
| `xargs -0 COMMAND` | NULL 구분 데이터를 명령어 인자로 전달 |
| `sha256sum -c FILE` | 저장된 해시 기준 무결성 검사 |
| `tee FILE` | 화면 출력과 파일 저장 동시 수행 |
| `2>&1` | 표준 오류를 표준 출력으로 통합 |
| `date +%F` | YYYY-MM-DD 형식 날짜 출력 |

### 12.11 Git Staging and Verification

| Command | Description |
|---|---|
| `git status --short` | Git 상태 간략 출력 |
| `git status --ignored` | 제외된 파일 포함 상태 조회 |
| `git check-ignore -v FILE` | 파일이 제외된 규칙 및 위치 확인 |
| `git add -f FILE` | 지정된 제외 파일 강제 등록 |
| `git ls-files` | Git Index 등록 파일 조회 |
| `git diff --cached --stat` | Staging 변경사항 통계 |
| `git diff --cached --check` | Staging 변경사항의 공백 오류 확인 |
| `git diff --cached --name-only` | Staging 변경 파일명 조회 |
| `git --no-pager diff --cached` | Pager 없이 Staging 변경사항 조회 |
| `git checkout-index --all --prefix=PATH` | Git Index 내용을 지정 경로에 추출 |

### Security Note

git add -f는 검토 및 승인된 실습용 파일에만 제한적으로 사용한다.

기존 보안 제외 정책을 우회하여 실제 업무 데이터나 인증 정보를 등록하지 않는다.

---

# Week 01 - Day 05. Linux 사용자 및 접근 권한 관리

## 1. 사용자 및 그룹 조회 명령어

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `whoami` | 현재 명령어를 실행하는 사용자 확인 |
| `id` | 현재 사용자의 UID, GID 및 그룹 정보 확인 |
| `id USER` | 지정한 사용자의 UID, GID 및 그룹 정보 확인 |
| `id -u` | 현재 사용자 UID 조회 |
| `id -g` | 현재 사용자의 기본 그룹 GID 조회 |
| `id -G` | 사용자가 속한 전체 그룹 ID 조회 |
| `id -Gn USER` | 지정 사용자가 속한 그룹 이름 조회 |
| `groups USER` | 지정 사용자의 그룹 소속 확인 |
| `getent passwd USER` | 사용자 계정 데이터베이스 조회 |
| `getent group GROUP` | 그룹 데이터베이스 조회 |
| `passwd -S USER` | 비밀번호 잠금 및 설정 상태 확인 |

## 2. 사용자 및 그룹 관리 명령어

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `groupadd GROUP` | 신규 그룹 생성 |
| `useradd -m USER` | 홈 디렉터리를 포함한 사용자 생성 |
| `useradd -m -s /bin/bash -g GROUP USER` | 홈 디렉터리, Shell 및 기본 그룹을 지정하여 사용자 생성 |
| `usermod -aG GROUP USER` | 기존 그룹 소속을 유지하면서 보조 그룹 추가 |
| `gpasswd -d USER GROUP` | 지정 그룹에서 사용자 제거 |

주의: 사용자 및 그룹 관리 명령어는 관리자 권한이 필요할 수 있다. 기존 업무용 계정에는 임의로 적용하지 않는다.

## 3. 파일 및 디렉터리 권한 조회

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `ls -l FILE` | 파일 접근 권한, 소유자 및 그룹 확인 |
| `ls -ld DIR` | 디렉터리 자체의 접근 권한 확인 |
| `stat FILE` | 파일의 상세 메타데이터 조회 |
| `stat -c '%A' FILE` | 문자 형식 권한 조회 |
| `stat -c '%a' FILE` | 숫자 형식 권한 조회 |
| `stat -c '%u' FILE` | 파일 소유자의 UID 조회 |
| `stat -c '%g' FILE` | 파일 소유 그룹의 GID 조회 |
| `stat -c '%U' FILE` | 파일 소유자 이름 조회 |
| `stat -c '%G' FILE` | 파일 소유 그룹 이름 조회 |
| `stat -c '%s' FILE` | 파일 크기를 Byte 단위로 조회 |
| `namei -l PATH` | 경로 구성 요소별 접근 권한 및 소유권 확인 |

## 4. 접근 권한 변경 명령어

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `chmod u+x FILE` | 파일 소유자에게 실행 권한 추가 |
| `chmod o-r FILE` | 기타 사용자의 읽기 권한 제거 |
| `chmod g+w FILE` | 소유 그룹에 쓰기 권한 추가 |
| `chmod u=rw,g=r,o= FILE` | 사용자 유형별 권한을 명시적으로 지정 |
| `chmod 600 FILE` | 소유자만 읽기 및 쓰기 허용 |
| `chmod 640 FILE` | 소유자 읽기·쓰기, 그룹 읽기 허용 |
| `chmod 644 FILE` | 소유자 읽기·쓰기, 그룹 및 기타 사용자 읽기 허용 |
| `chmod 660 FILE` | 소유자 및 그룹 읽기·쓰기 허용 |
| `chmod 700 DIR` | 소유자만 디렉터리 접근 허용 |
| `chmod 740 FILE` | 소유자 전체 권한, 그룹 읽기 허용 |
| `chmod 750 FILE` | 소유자 전체 권한, 그룹 읽기·실행 허용 |
| `chmod 755 DIR` | 소유자 전체 권한, 그룹 및 기타 사용자 읽기·통과 허용 |
| `chmod -R MODE DIR` | 하위 파일 및 디렉터리 권한을 재귀적으로 변경 |

chmod -R은 광범위한 권한 변경을 발생시키므로 적용 범위를 충분히 검토해야 한다.

## 5. Linux 숫자 권한 계산 기준

| 권한 | 문자 | 숫자 |
|---|---|---:|
| 읽기 | r | 4 |
| 쓰기 | w | 2 |
| 실행 | x | 1 |
| 권한 없음 | - | 0 |

예시: 750

- 소유자: 7 = 읽기 + 쓰기 + 실행
- 소유 그룹: 5 = 읽기 + 실행
- 기타 사용자: 0 = 접근 권한 없음

디렉터리에서 x 권한은 해당 경로를 통과할 수 있는 권한을 의미한다.

## 6. 파일 소유자 및 그룹 변경

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `chown USER FILE` | 파일 소유자 변경 |
| `chown USER:GROUP FILE` | 파일 소유자와 소유 그룹 동시 변경 |
| `chown :GROUP FILE` | 파일 소유 그룹만 변경 |
| `chgrp GROUP FILE` | 파일 소유 그룹 변경 |
| `chown -R USER:GROUP DIR` | 하위 경로까지 소유권을 재귀적으로 변경 |

파일에 권한이 설정되어 있어도 해당 사용자가 소유자 또는 소유 그룹에 해당하지 않으면 접근이 제한될 수 있다.

## 7. ACL 접근 권한 관리

ACL(Access Control List)은 특정 사용자나 그룹에 기본 Linux 권한보다 세분화된 접근 권한을 설정하는 기능이다.

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `getfacl FILE` | 파일의 ACL 정보 조회 |
| `getfacl -R DIR` | 하위 경로까지 ACL 정보 조회 |
| `getfacl -R -P DIR` | 심볼릭 링크를 따라가지 않고 ACL 정보 수집 |
| `setfacl -m g:GROUP:r FILE` | 지정 그룹에 읽기 권한 부여 |
| `setfacl -m g:GROUP:rx FILE` | 지정 그룹에 읽기·실행 권한 부여 |
| `setfacl -m u:USER:rw FILE` | 지정 사용자에 읽기·쓰기 권한 부여 |
| `setfacl -m m::--- FILE` | ACL Mask의 유효 권한 제한 |
| `setfacl -m m::r-- FILE` | ACL Mask에서 읽기 권한 허용 |
| `setfacl -m g:GROUP:--x DIR` | 지정 그룹에 디렉터리 통과 권한 부여 |
| `setfacl -x g:GROUP FILE` | 지정 그룹의 ACL 항목 제거 |
| `setfacl -b FILE` | 확장 ACL 제거 |
| `setfacl --restore=FILE` | 저장된 ACL 및 소유권 정보 복원 |
| `setfacl --restore=-` | 표준 입력으로 전달된 ACL 정보 복원 |

ACL Mask는 소유 그룹 및 이름이 지정된 사용자와 그룹의 실제 유효 권한을 제한한다.

## 8. 사용자별 접근 권한 검사

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `test -r FILE` | 읽기 가능 여부 확인 |
| `test -w FILE` | 쓰기 가능 여부 확인 |
| `test -x FILE` | 실행 가능 여부 확인 |
| `test -f FILE` | 일반 파일 존재 여부 확인 |
| `test ! -e FILE` | 해당 경로가 존재하지 않는지 확인 |
| `sudo -u USER test -r FILE` | 지정 사용자의 읽기 권한 확인 |
| `sudo -u USER test -w FILE` | 지정 사용자의 쓰기 권한 확인 |
| `sudo -u USER test -x FILE` | 지정 사용자의 실행 권한 확인 |

test 명령어의 종료 상태 0은 조건이 참임을 의미하며, 1은 조건이 거짓임을 의미한다.

## 9. 관리자 권한 관리

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `sudo COMMAND` | 기본적으로 root 권한으로 명령어 실행 |
| `sudo -u USER COMMAND` | 지정 사용자 권한으로 명령어 실행 |
| `sudo -u USER bash -c 'COMMAND'` | 지정 사용자의 Bash에서 명령어 실행 |
| `sudo -l` | 현재 사용자의 sudo 허용 정책 조회 |
| `sudo -l -U USER` | 지정 사용자의 sudo 허용 정책 조회 |
| `sudo -v` | sudo 인증 갱신 |
| `sudo -k` | 기존 sudo 인증 캐시 무효화 |
| `sudo -n COMMAND` | 비밀번호 입력 요청 없이 sudo 실행 |

관리자 권한은 필요한 작업에만 제한적으로 사용한다.

## 10. umask 및 특수 권한 관리

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `umask` | 신규 파일의 기본 권한 제외 설정 조회 |
| `umask -S` | umask를 문자 형식으로 조회 |
| `umask 0022` | 일반적인 신규 파일 및 디렉터리 권한 설정 |
| `umask 0027` | 기타 사용자 권한 및 그룹 쓰기 제한 |
| `umask 0077` | 소유자만 접근 가능하도록 설정 |
| `chmod g+s DIR` | SetGID 설정 |
| `chmod g-s DIR` | SetGID 제거 |
| `chmod 2770 DIR` | SetGID 및 공유 디렉터리 권한 설정 |
| `chmod +t DIR` | Sticky Bit 설정 |
| `chmod -t DIR` | Sticky Bit 제거 |
| `chmod 1770 DIR` | Sticky Bit 및 공유 디렉터리 권한 설정 |

### umask 적용 예시

| umask | 일반 파일 | 디렉터리 |
|---|---|---|
| 0022 | 644 | 755 |
| 0027 | 640 | 750 |
| 0077 | 600 | 700 |

위 결과는 기본 요청 권한이 파일 666, 디렉터리 777이며 기본 ACL이 없는 환경을 기준으로 한다.

### 특수 권한의 역할

| 구분 | 숫자 | 기능 |
|---|---:|---|
| SetUID | 4 | 실행 파일 소유자의 유효 UID로 동작하는 기능 |
| SetGID | 2 | 디렉터리의 신규 파일 그룹 상속 또는 실행 그룹 변경 |
| Sticky Bit | 1 | 공유 디렉터리 내 다른 사용자 파일의 삭제 및 이름 변경 제한 |

이번 실습에서는 SetUID가 설정된 기존 시스템 파일의 메타데이터만 조회하였다.

## 11. 파일 관리 및 장애 대응 명령어

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `install -m MODE SRC DEST` | 권한을 지정하면서 파일 복사 |
| `rm -i FILE` | 사용자 확인 후 파일 삭제 |
| `rm -f -- FILE` | 확인 메시지 없이 지정 파일 삭제 시도 |
| `rmdir DIR` | 비어 있는 디렉터리 삭제 |
| `diff -u FILE1 FILE2` | 변경 전후 파일 내용 비교 |
| `cmp -s FILE1 FILE2` | 출력 없이 파일 내용 일치 여부 검사 |
| `sha256sum FILE` | 파일의 SHA-256 해시 생성 |
| `sha256sum -c FILE` | 저장된 해시와 실제 파일 내용 비교 |
| `command -v COMMAND` | 명령어 존재 여부 및 실행 경로 확인 |

## 12. Shell Script 및 자동 검증 문법

| 문법 | 기능 및 사용 목적 |
|---|---|
| `for ... in ...` | 여러 대상에 대해 반복 작업 수행 |
| `if ... then ... fi` | 조건에 따른 작업 분기 |
| `case ... esac` | 여러 조건에 따른 분기 |
| `local VARIABLE` | 함수 내부의 지역 변수 정의 |
| `shift N` | 지정 개수의 위치 인자 제거 |
| `"$@"` | 전달받은 인자를 각각 유지하여 전달 |
| `$((...))` | 정수 연산 수행 |
| `$?` | 직전 명령어 종료 상태 조회 |
| `PIPESTATUS` | 파이프라인 구성 명령어별 종료 상태 |
| `tee FILE` | 화면 출력과 파일 저장을 동시에 수행 |
| `trap COMMAND EXIT` | 스크립트 종료 시 지정 작업 수행 |
| `set -euo pipefail` | 오류 및 미정의 변수, 파이프라인 실패 감지 강화 |
| `bash -n SCRIPT` | 실행하지 않고 Bash 문법 검사 |

## 13. 환경 복원 및 경로 정규화

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `mktemp -d TEMPLATE` | 고유한 임시 디렉터리 생성 |
| `realpath PATH` | 정규화된 절대 경로 조회 |
| `dirname PATH` | 상위 디렉터리 경로 조회 |
| `find PATH -printf '%P\n'` | 시작 경로를 제외한 상대 경로 출력 |
| `LC_ALL=C sort` | 일관된 기준으로 문자열 정렬 |
| `sed 's#^\./##'` | 경로 시작 부분의 ./ 제거 |
| `grep -c PATTERN FILE` | 일치하는 줄의 개수 확인 |
| `grep -n PATTERN FILE` | 일치한 내용의 줄 번호 확인 |

상대 경로가 동일한 파일을 가리키더라도 문자열 표기 방식이 다르면 비교 결과가 달라질 수 있으므로 정규화가 필요하다.

## 14. Git 기반 실습 환경 검증

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `git status --short` | 파일 변경 및 등록 상태를 간략히 확인 |
| `git check-ignore -v FILE` | 파일에 적용된 Git Ignore 규칙 확인 |
| `git add -f FILE` | Ignore된 파일을 명시적으로 등록 |
| `git ls-files` | Git Index에 등록된 파일 확인 |
| `git checkout-index --all --prefix=PATH/` | 등록 예정 파일을 별도 경로로 추출 |
| `git diff --cached` | Commit 예정 변경사항 확인 |
| `git diff --cached --check` | 등록 예정 변경사항의 공백 문제 등 확인 |

Git은 일반 파일의 내용 및 실행 가능 여부 등을 관리하지만 Linux 소유권, ACL, 특수 권한 및 빈 디렉터리를 그대로 보존하지 않는다.

따라서 환경 복원 스크립트에서 별도로 구성해야 한다.

## 15. 주요 종료 상태 정리

| 종료 상태 | 의미 |
|---|---|
| 0 | 명령어 성공 또는 검사 조건 충족 |
| 1 | 일반적인 실행 실패 또는 검사 조건 불충족 |
| 2 | 명령어에 따라 사용 오류 또는 접근 실패 등 |
| 126 | 명령어를 찾았으나 실행할 수 없음 |
| 127 | 명령어를 찾을 수 없음 |

종료 상태의 의미는 명령어마다 다를 수 있다.

예를 들어 diff의 종료 상태 1은 파일 내용이 서로 다르다는 의미이며, 반드시 명령어 실행 오류를 뜻하는 것은 아니다.

## 16. Day 05 핵심 학습 내용

- 사용자와 그룹을 활용하여 업무별 접근 권한을 구성한다.
- 권한 문제 발생 시 chmod, chown, chgrp, getfacl, namei 등을 종합적으로 활용한다.
- 최소 권한 원칙에 따라 필요한 권한만 부여한다.
- ACL Mask와 상위 디렉터리 접근 권한도 확인한다.
- SetGID는 그룹 상속을 제어하며 Sticky Bit는 공유 디렉터리의 삭제 및 이름 변경을 제한한다.
- 명령어 종료 상태와 실제 파일 상태를 함께 확인한다.
- 파일 내용과 접근 권한을 각각 검증한다.
- 독립적인 테스트 경로를 활용하여 기존 환경을 보호한다.
- 실제 Git에 등록될 파일만 이용하여 환경 재현성을 검증한다.

일부 명령어는 복습 및 향후 활용을 위한 참조 명령어이다. 실제 실행 여부와 성공 여부는 개별 실습 증빙을 기준으로 판단한다.

---

# Week 01 - Day 06. Linux 통합 운영 및 상태 점검 자동화

## 1. 프로세스 조회 및 실행 상태 분석

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `ps` | 현재 프로세스 정보 조회 |
| `ps -ef` | 전체 프로세스 및 실행 정보 조회 |
| `ps aux` | 전체 프로세스의 CPU, Memory 및 상태 조회 |
| `ps -p PID` | 지정한 PID의 프로세스 조회 |
| `ps -p PID -o pid,ppid,stat,comm` | PID, 부모 PID, 상태, 명령어 조회 |
| `ps -p PID -o stat=` | 헤더 없이 프로세스 상태만 출력 |
| `ps -p PID -o stat=,comm=` | 헤더 없이 상태와 명령어 출력 |
| `pgrep -f PATTERN` | 전체 명령어 문자열에서 패턴에 해당하는 PID 검색 |
| `sleep SECONDS` | 지정한 시간만큼 실행 대기 |
| `sleep SECONDS &` | 테스트용 백그라운드 프로세스 생성 |
| `$!` | 마지막으로 실행한 백그라운드 프로세스 PID |
| `wait PID` | 자식 프로세스 종료 대기 및 종료 상태 반환 |

### 주요 프로세스 정보

| 항목 | 의미 |
|---|---|
| PID | 프로세스 식별 번호 |
| PPID | 부모 프로세스 식별 번호 |
| STAT | 프로세스 실행 상태 |
| COMMAND | 실행 중인 명령어 |
| RSS | 실제 메모리에 상주하는 영역의 크기 |
| VSZ | 프로세스의 가상 메모리 크기 |

PID는 재사용될 수 있으므로 PID만으로 특정 서비스의
동일성을 보장할 수 없다.


## 2. 프로세스 상태 코드

| 상태 | 의미 | 실습 Health Check 판정 |
|---|---|---|
| R | 실행 중 또는 실행 가능 상태 | PASS |
| S | Interruptible Sleep | PASS |
| I | Idle Kernel Thread | PASS |
| D | Uninterruptible Sleep | WARN |
| T | 시그널에 의해 정지된 상태 | FAIL |
| t | 디버깅 등에 의해 추적 정지된 상태 | FAIL |
| Z | Zombie Process | FAIL |
| X / x | Dead Process | FAIL |
| Not Found | 프로세스 부재 또는 조회 불가 | WARN |
| Unknown | 알 수 없는 상태 | FAIL |

STAT의 추가 문자인 +는 Foreground Process Group에
속해 있음을 의미한다.

S+ 상태 자체는 오류를 의미하지 않는다.

Health Check 판정 기준은 이번 실습에서 정의한
정책이며 실제 운영 환경에서는 변경할 수 있다.


## 3. Shell Job 및 프로세스 제어

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `jobs` | 현재 Shell의 Job 목록 조회 |
| `jobs -l` | Job 목록 및 PID 조회 |
| `fg %N` | 지정 Job을 Foreground에서 실행 |
| `bg %N` | 정지된 Job을 Background에서 재개 |
| `Ctrl + Z` | Foreground Job 정지 요청 |
| `Ctrl + C` | Foreground Process Group에 SIGINT 전달 |
| `kill PID` | 기본 SIGTERM 시그널 전달 |
| `kill -STOP PID` | 프로세스 실행 정지 |
| `kill -CONT PID` | 정지된 프로세스 실행 재개 |
| `kill -TERM PID` | 프로세스 종료 요청 |
| `kill -KILL PID` | 프로세스 강제 종료 |
| `kill -0 PID` | 실제 시그널 없이 존재 및 접근 가능 여부 확인 |

### Signal 비교

| Signal | 번호 | 주요 기능 |
|---|---:|---|
| SIGINT | 2 | 인터럽트 요청 |
| SIGKILL | 9 | 강제 종료 |
| SIGTERM | 15 | 종료 요청 |
| SIGCONT | 18 | 정지 상태 재개 |
| SIGSTOP | 19 | 실행 정지 |
| SIGTSTP | 20 | Terminal 기반 실행 정지 요청 |

번호는 이번 Linux 실습 환경의 일반적인 기준이다.

이식성을 위해 숫자보다 Signal 이름을 사용하는
방식을 권장한다.

SIGKILL과 SIGSTOP은 프로세스가 가로채거나
무시할 수 없는 Signal이다.

실제 운영 프로세스에 Signal을 전달하기 전에는
대상 프로세스의 정확한 식별이 필요하다.


## 4. CPU 및 시스템 부하 분석

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `uptime` | 시스템 실행 시간 및 Load Average 조회 |
| `nproc` | 현재 프로세스에서 사용 가능한 처리 장치 수 조회 |
| `top` | 프로세스 및 시스템 리소스 실시간 조회 |
| `cat /proc/loadavg` | 커널이 제공하는 시스템 부하 정보 조회 |
| `head -n 1 /proc/stat` | 전체 CPU 누적 시간 정보 조회 |

### CPU와 Load Average의 차이

CPU Usage는 일정 측정 구간의 CPU 사용 비율이다.

Load Average는 실행 가능 상태 및 특정 대기 상태에
있는 작업의 평균적인 시스템 부하를 나타낸다.

Linux Load Average는 일반적으로 1분, 5분, 15분
구간의 값을 제공한다.

Load Average를 CPU 사용률과 동일한 개념으로
해석하지 않는다.

### CPU 사용률 계산 원리

두 측정 시점의 CPU 누적 시간 차이를 비교하여
측정 구간의 사용률을 계산한다.

이번 Health Check에서는 /proc/stat의 CPU 누적
시간을 두 번 측정하고 약 1초 간격의 변화량을
활용하였다.

짧은 측정 구간의 결과는 장기적인 시스템 부하를
대표하지 않을 수 있다.


## 5. Memory 및 Disk 분석

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `free -h` | 메모리 정보를 사람이 읽기 쉬운 단위로 출력 |
| `free -b` | 메모리 정보를 Byte 단위로 출력 |
| `df -h` | 파일시스템 용량을 읽기 쉬운 단위로 조회 |
| `df -P PATH` | 지정 경로의 파일시스템 정보 조회 |
| `df -i` | 파일시스템 Inode 사용량 조회 |
| `df --output=itotal,iused,iavail,ipcent .` | Inode 관련 필드만 선택하여 조회 |
| `LC_ALL=C` | 명령어 출력 언어 및 문자 처리 기준 통일 |

### Memory 사용률 기준

이번 Health Check에서는 다음 기준을 사용하였다.

```text
Memory Usage =
(Total Memory - Available Memory) / Total Memory * 100
```

Available Memory는 단순한 Free Memory와 다르며
필요한 경우 활용할 수 있는 메모리의 추정값을 포함한다.

### Disk 및 Inode 차이

Disk Usage는 파일시스템의 저장 용량 사용량을 나타낸다.

Inode Usage는 파일 및 디렉터리를 관리하는 메타데이터
구조의 사용량을 나타낸다.

저장 공간이 남아 있어도 Inode가 부족하면
새로운 파일을 생성하지 못할 수 있다.

WSL2에서 조회한 가상 파일시스템 용량은 Windows의
실제 물리 디스크 용량과 다를 수 있다.


## 6. 파일 무결성 및 접근 권한 심화 활용

기본 sha256sum, cmp, diff, stat, getfacl 및 setfacl
명령어는 이전 Day에서 학습하였다.

이번에는 장애 발생 원인과 복구 결과를 검증하는
방식으로 활용하였다.

| 활용 방법 | 목적 |
|---|---|
| `sudo sha256sum -c MANIFEST` | 제한된 권한의 파일 무결성 확인 |
| `cmp -s FILE1 FILE2` | 복구 파일 및 기준 파일의 내용 일치 확인 |
| `stat -c '%a' FILE` | 숫자 권한만 조회 |
| `stat -c '%A' FILE` | 문자 권한만 조회 |
| `stat -c '%U' FILE` | 파일 소유자 조회 |
| `stat -c '%G' FILE` | 파일 소유 그룹 조회 |
| `sudo -u labops test -r FILE` | 운영 계정의 실제 읽기 접근 검사 |
| `sudo -u labops test -w FILE` | 운영 계정의 실제 쓰기 접근 검사 |
| `sudo -u labops test -x FILE` | 운영 계정의 실제 실행 접근 검사 |
| `chmod u-r FILE` | 소유자 읽기 권한 제거 |
| `chmod u+r FILE` | 소유자 읽기 권한 복구 |
| `chmod u-w FILE` | 소유자 쓰기 권한 제거 |
| `chmod u+w FILE` | 소유자 쓰기 권한 복구 |
| `setfacl -m m::r-- FILE` | ACL Mask에서 쓰기 및 실행 제한 |
| `setfacl -m m::r-x FILE` | ACL Mask를 읽기 및 실행 가능 범위로 설정 |

### 파일 권한 장애 재현 기준

장애 재현은 반드시 독립적인 실습 복제 파일에서
수행한다.

실제 운영 파일 또는 기존 원본 파일의 권한을
임의로 변경하지 않는다.

SHA-256은 파일 내용의 무결성을 검사한다.

파일 소유권과 접근 권한은 ACL 및 메타데이터
검사를 통해 별도로 검증해야 한다.


## 7. sudo 인증 관리

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `sudo -v` | sudo 인증 정보 갱신 |
| `sudo -n COMMAND` | 비밀번호 입력 요청 없이 관리자 명령어 실행 |
| `sudo -n true` | 비대화형 관리자 명령어 실행 가능 여부 확인 |
| `sudo -n -u labops true` | 비대화형 운영 실습 계정 실행 가능 여부 확인 |

sudo -v는 특정 관리자 명령어를 실행하는 것이
아니라 인증 상태를 갱신하는 명령어이다.

sudo -n은 인증이 필요한 상황에서도 비밀번호
입력을 요청하지 않고 실패 상태를 반환한다.

자동화 실행 전 관리자 인증 상태를 검사하여
중간 작업 실패 가능성을 줄인다.


## 8. Bash 실행 및 인터프리터 확인

| 명령어 및 문법 | 기능 및 사용 목적 |
|---|---|
| `#!/usr/bin/env bash` | Bash 인터프리터 지정 |
| `bash SCRIPT` | Bash를 명시하여 스크립트 실행 |
| `./SCRIPT` | 실행 권한 및 인터프리터에 따라 직접 실행 |
| `bash -n SCRIPT` | 실행 없이 Bash 문법 검사 |
| `od -An -tx1 -N4 FILE` | 파일 시작 4바이트를 16진수로 확인 |
| `head -n 1 FILE` | 파일 첫 번째 줄 확인 |

### Shebang 검증

Shebang은 반드시 파일의 첫 번째 줄에서 시작해야 한다.

앞에 빈 줄이 존재하면 직접 실행 시 정상적인
인터프리터 선택이 이루어지지 않을 수 있다.

Bash 문법 검사가 성공하더라도 직접 실행에 필요한
Shebang 및 실행 권한이 정상이라는 의미는 아니다.

스크립트 내부의 AWK 프로그램도 별도 실행 검증이
필요하다.


## 9. Bash 변수 및 문자열 처리 심화

| 문법 | 기능 및 사용 목적 |
|---|---|
| `${VARIABLE:-}` | 변수 미설정 또는 빈 값일 때 기본값 사용 |
| `${VARIABLE:-DEFAULT}` | 변수 미설정 또는 빈 값일 때 지정 기본값 사용 |
| `${STATE:0:1}` | 문자열의 첫 번째 문자 추출 |
| `${BASH_SOURCE[0]}` | 현재 Bash 스크립트의 파일 경로 |
| `$(COMMAND)` | 명령어 출력 결과를 문자열로 저장 |
| `[[ -n "$VARIABLE" ]]` | 문자열이 비어 있지 않은지 검사 |
| `[[ -z "$VARIABLE" ]]` | 문자열이 비어 있는지 검사 |
| `[[ -d "$PATH" ]]` | 디렉터리 존재 여부 검사 |
| `[[ "$VALUE" =~ REGEX ]]` | 정규표현식 일치 여부 검사 |
| `<<< "$OUTPUT"` | 문자열을 명령어의 표준 입력으로 전달 |

### 스크립트 기준 경로 설정

다음 표현식은 스크립트가 위치한 디렉터리를 기준으로
상위 디렉터리의 절대 경로를 계산한다.

```bash
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
```

현재 Terminal의 작업 위치에 의존하지 않고
스크립트 기준 경로를 계산하기 위해 활용하였다.

단, BASE_DIR 계산 자체가 실패하는 경우도
별도로 처리할 필요가 있다.


## 10. AWK 데이터 유효성 검사

| AWK 문법 | 기능 및 사용 목적 |
|---|---|
| `awk -F, 'PROGRAM' FILE` | 쉼표 기준 필드 구분 |
| `BEGIN` | 데이터 처리 전 초기화 |
| `END` | 데이터 처리 이후 최종 집계 |
| `NR` | 현재 레코드 번호 |
| `NF` | 현재 레코드의 필드 개수 |
| `$0` | 현재 레코드 전체 |
| `$1` | 첫 번째 필드 |
| `$3` | 세 번째 필드 |
| `$NF` | 마지막 필드 |
| `seen[$1]++` | 품번별 등장 횟수 기록 및 중복 확인 |
| `sum += $3` | 세 번째 필드 누적 합계 계산 |
| `next` | 다음 레코드 처리 |
| `exit 1` | AWK 프로그램 실패 상태 반환 |

### 재고 수량 형식 검사

```awk
$3 !~ /^[0-9]+$/
```

세 번째 필드가 음이 아닌 정수 문자열 형식과
일치하지 않는 경우를 탐지한다.

### 재고 집계 검사

```bash
awk -F, 'NR > 1 {sum += $3} END {print sum+0}' data/inventory.csv
```

기존 애플리케이션에서는 숫자가 아닌 문자열이
포함된 재고 수량을 집계할 때 업무 데이터 오류가
발생하였다.

단순 합계 계산 이전에 데이터 형식 검증이 필요하다.

이번 검사 방식은 단순한 CSV 샘플을 대상으로 하며
범용 CSV Parser를 대체하지 않는다.


## 11. 로그 및 증빙 처리 심화

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `tail -n 14 FILE` | 최근 실행 로그 14개 조회 |
| `head -n 98 FILE` | 기존 로그 98개 조회 |
| `grep -Fx PATTERN FILE` | 전체 행이 지정 문자열과 일치하는지 검사 |
| `grep -Fxq PATTERN FILE` | 일치 여부만 종료 상태로 반환 |
| `grep -Eq PATTERN FILE` | 확장 정규표현식 일치 여부 검사 |
| `grep -hEc PATTERN FILES` | 파일별 일치 행 개수를 파일명 없이 출력 |
| `uniq -d` | 정렬된 입력에서 중복된 항목 출력 |

### 기존 로그 보존 검증

기존 로그가 유지된 상태에서 새로운 로그만 추가되었는지
확인하기 위해 기존 범위의 내용 비교를 수행하였다.

단순히 전체 줄 수만 비교하는 것으로는
로그 내용의 무결성을 보장할 수 없다.


## 12. Bash 오류 처리 및 Subshell

| 문법 | 기능 및 사용 목적 |
|---|---|
| `set -u` | 미정의 변수 사용 시 오류 처리 |
| `set -o pipefail` | 파이프라인 실패 상태 반영 |
| `return N` | 함수의 종료 상태 반환 |
| `( COMMANDS )` | Subshell에서 명령어 실행 |
| `trap FUNCTION EXIT` | Shell 종료 시 정리 함수 실행 시도 |
| `trap - EXIT` | 기존 EXIT Trap 제거 |
| `COMMAND || true` | 의도적으로 실패 상태를 허용할 때 사용 |
| `2>&1` | 표준 오류를 표준 출력에 통합 |

### Subshell 활용

Subshell 내부에서 실행하는 exit는
부모 Shell 전체를 종료하지 않는다.

따라서 독립적인 검증 작업과 종료 상태 관리에
활용할 수 있다.

### 오류 발생 이후 검사 지속

Health Check 및 회귀 테스트에서는 예상된 실패를
기록한 후 나머지 검사를 계속 수행해야 한다.

이 때문에 set -e를 일괄 적용하지 않고
명령어 실행 결과를 명시적으로 확인하였다.

Trap은 정상적인 종료 및 일부 오류 상황의
정리 작업에 활용할 수 있지만 강제 종료,
시스템 장애 또는 인증 만료 상황에서의 복구를
항상 보장하는 것은 아니다.


## 13. 파이프라인 실행 결과 및 증빙 저장

기존 Day에서 학습한 PIPESTATUS와 tee를
자동 검증 결과 저장에 활용하였다.

### 실행 결과와 저장 결과 분리

```bash
bash -n scripts/health-check.sh 2>&1 |
    tee syntax-test.txt

TEST_RC=("${PIPESTATUS[@]}")

echo "Verification Exit Code: ${TEST_RC[0]}"
echo "Evidence Save Exit Code: ${TEST_RC[1]}"
```

첫 번째 종료 상태는 검사 명령어의 성공 여부이며
두 번째 종료 상태는 tee의 파일 저장 성공 여부이다.

증빙 저장이 성공했다고 해서 실제 검사까지
성공했다는 의미는 아니다.

PIPESTATUS는 파이프라인 직후 다른 명령어를
실행하기 전에 저장해야 한다.


## 14. Health Check Script 사용 명령어

| 실행 옵션 | 기능 |
|---|---|
| `--test-pass` | PASS 기본 판정 검증 |
| `--test-warn` | WARN 기본 판정 검증 |
| `--test-fail` | FAIL 기본 판정 검증 |
| `--test-thresholds` | 리소스 임계값 검증 |
| `--test-process-states` | 프로세스 상태 판정 검증 |
| `--resources` | CPU, Memory, Disk 검사 |
| `--process PID` | 지정 PID의 프로세스 상태 검사 |
| `--files TARGET` | 파일 및 권한 검사 |
| `--data TARGET` | 업무 데이터 및 최근 로그 검사 |
| `--all TARGET PID` | 전체 통합 검사 |

### Health Check 종료 상태

| Exit Code | 의미 |
|---|---|
| 0 | PASS |
| 1 | FAIL |
| 2 | WARN |

이는 이번 Health Check Script에서 정의한
종료 상태 정책이다.

Linux 명령어 전체에 동일하게 적용되는
종료 상태 규칙은 아니다.

판정 우선순위는 FAIL, WARN, PASS 순서이다.


## 15. 프로세스 및 명령어 종료 상태 심화

| Exit Code | 일반적인 Bash 해석 |
|---|---|
| 0 | 정상 종료 |
| 1 | 일반적인 실패 또는 조건 불충족 |
| 126 | 명령어를 찾았으나 실행할 수 없음 |
| 127 | 명령어를 찾을 수 없음 |
| 130 | SIGINT 관련 종료 상태 |
| 137 | SIGKILL 관련 종료 상태 |
| 143 | SIGTERM 관련 종료 상태 |

Bash에서는 Signal에 의해 종료된 명령어의 상태를
일반적으로 128 + Signal Number 형태로 표현한다.

종료 상태 0은 프로그램의 정상 종료를 나타낼 수
있지만 업무 데이터 처리 결과의 정확성을
보장하지는 않는다.

Silent Failure 실습에서 애플리케이션은 Exit 0을
반환하였으나 재고 합계는 비정상 상태였다.


## 16. 환경 분리 및 백업

| 명령어 | 기능 및 사용 목적 |
|---|---|
| `mktemp -d TEMPLATE` | 고유한 임시 실습 디렉터리 생성 |
| `cp -a SOURCE DEST` | 디렉터리 구조 및 주요 메타데이터 보존 복사 |
| `cp -p SOURCE DEST` | 파일 권한, 소유권, 시간 정보 보존 시도 |
| `tar --acls --xattrs -czf ARCHIVE PATH` | ACL 및 확장 속성을 포함한 압축 백업 생성 |
| `tar -tzf ARCHIVE` | 압축 백업에 포함된 파일 목록 조회 |
| `gzip -t ARCHIVE` | gzip 압축 스트림 무결성 검사 |
| `sha256sum ARCHIVE` | 백업 파일 해시값 생성 |

백업 파일의 압축 및 SHA-256 검사가 정상이라고
실제 새로운 환경에서의 복원까지 보장되는 것은 아니다.

복원 이후 파일 내용, 소유권, ACL 및 실행 상태를
별도로 검증해야 한다.

백업 파일에는 실제 시스템 정보가 포함될 수 있으므로
공개 Git 저장소에 무조건 등록하지 않는다.


## 17. 회귀 테스트 및 자동 검증 설계

회귀 테스트는 기존 기능이 변경 이후에도
예상대로 작동하는지 확인하기 위한 검증이다.

이번 실습에서는 다음 구조를 적용하였다.

```text
검증 대상 선택
    |
예상 종료 상태 정의
    |
실제 명령어 실행
    |
실제 종료 상태 저장
    |
예상 결과와 비교
    |
PASS / FAIL 집계
    |
최종 종료 상태 반환
```

### 구현에 활용한 문법

| 문법 | 활용 목적 |
|---|---|
| `local title="$1"` | 검사 이름 저장 |
| `local expected="$2"` | 예상 종료 상태 저장 |
| `shift 2` | 앞의 검사 이름과 예상 상태 인자 제거 |
| `"$@"` | 나머지 인자를 실제 명령어로 실행 |
| `actual=$?` | 실행 결과 저장 |
| `CHECKED=$((CHECKED + 1))` | 검증 횟수 증가 |
| `FAILED=$((FAILED + 1))` | 실패 횟수 증가 |

기존 회귀 테스트에서는 v0.1에 VERSION 변수가
없다는 사실을 고려하지 않아 검사 오류가 발생하였다.

버전별 구조 검사와 기본 기능 실행 검사를 구분하여
최종 검증을 완료하였다.


## 18. Day 06 핵심 학습 내용

- 프로세스의 존재 여부와 실행 상태를 구분한다.
- 프로세스 종료 상태와 실제 업무 결과를 함께 확인한다.
- CPU, Memory, Disk, Inode 상태를 구분하여 분석한다.
- Signal을 활용하여 테스트 프로세스를 제어한다.
- 파일 내용의 무결성과 실제 접근 권한을 구분한다.
- Bash 문법과 내부 AWK 문법을 별도로 검증한다.
- 관리자 인증 상태를 자동화 실행 전에 확인한다.
- Subshell과 Trap을 활용하여 실습 환경을 보호한다.
- 검증 결과와 증빙 저장 결과를 구분한다.
- 개별 검사 함수를 재사용하여 통합 점검 기능을 구성한다.
- 데이터 오류와 애플리케이션 실행 오류를 구분한다.
- 최초 실패 증빙과 개선 이후 결과를 함께 관리한다.
- 장애 복구 이후 원본 파일과 기존 로그를 검증한다.

일부 명령어는 복습 및 향후 활용을 위한 참조 명령어이다.

모든 명령어와 옵션을 독립적으로 실행하였다는 의미는
아니며 실제 수행 여부는 개별 실습 기록을 기준으로 한다.
