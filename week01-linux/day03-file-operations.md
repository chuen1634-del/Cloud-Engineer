# Week 01 - Day 03: Linux File Operations

## 1. Objective

Linux 파일 생성, 복사, 이동, 삭제 및 디스크 사용량 분석 방법을 학습하고, 가상의 서버 설정 파일을 활용하여 변경 관리와 백업·복구 절차를 실습한다.

## 2. Lab Environment

| Component | Specification |
|---|---|
| Host OS | Windows |
| Linux Distribution | Ubuntu 24.04 LTS |
| Virtualization | WSL2 |
| Filesystem | ext4 |
| Lab Directory | `~/linux-labs/day03-file-operations/server` |
| Version Control | Git |
| Lab Date | 2026-11-27 |

## 3. Lab 01 - File Creation and Identification

### Commands

```bash
mkdir -p config logs data backup

touch config/server.conf
touch logs/access.log
touch data/sample.txt

echo "SERVER_PORT=8080" > config/server.conf
echo "SERVER_NAME=lab-server" >> config/server.conf
echo "ENVIRONMENT=development" >> config/server.conf

cat config/server.conf
file config/server.conf logs/access.log data/sample.txt
file config
file /usr/bin/ls

ls -lh config/server.conf
wc -l config/server.conf
wc -c config/server.conf
```

### Verified Results

| Item | Result |
|---|---|
| Configuration File | ASCII text |
| Log File | Empty |
| Sample File | Empty |
| File Permission | 644 |
| Configuration Lines | 3 |
| Configuration Size | 64 Bytes |
| Linux Executable | ELF 64-bit, x86-64, dynamically linked |

### Key Learnings

- `>`는 기존 파일 내용을 덮어쓴다.
- `>>`는 기존 내용에 새로운 출력을 추가한다.
- `file`은 파일 내용과 특성에 기반하여 파일 유형을 식별한다.
- `wc -l`과 `wc -c`로 줄바꿈 수와 바이트 수를 확인할 수 있다.

## 4. Lab 02 - File Copy and Backup

### Commands

```bash
cp config/server.conf backup/server.conf.bak
cp -p config/server.conf backup/server-preserved.conf
cp -r config backup/config-backup

sha256sum config/server.conf backup/server.conf.bak

stat -c '%n | %a | %y' config/server.conf backup/server.conf.bak backup/server-preserved.conf

diff -r config backup/config-backup
echo $?
```

### Verified Results

| File | Permission | Modification Time |
|---|---|---|
| Original | 644 | 15:15:24 |
| Standard Copy | 644 | 15:39:33 |
| Preserved Copy | 644 | 15:15:24 |

- 원본과 백업 파일의 SHA-256 해시값 일치.
- `cp -p` 복사본의 접근 권한 및 수정 시간 보존 확인.
- 디렉터리 비교 결과 Exit Status 0 확인.

### Baseline SHA-256

```text
14d0f569cba55370405aef01393911f05d1e5f6267a53a5d5f7ea3ed1c4494f1
```

## 5. Lab 03 - File Move and Rename

### Commands

```bash
mv logs/test.log logs/application.log
mv logs/application.log backup/logs/
mv data/report.txt backup/report-archived.txt
mv -i data/conflict.txt backup/conflict.txt
mv -ivT backup/logs backup/archived-logs
```

### Verified Results

| Item | Result |
|---|---|
| Archived Log | backup/archived-logs/application.log |
| Archived Report | backup/report-archived.txt |
| Archived Log Content | STATUS=success |
| Archived Report Content | RECORD_ID=001 |
| Existing Conflict File | VERSION=original |
| Source Conflict File | VERSION=new |

실제 디렉터리 이름과 조회 경로의 불일치로 파일 조회 오류가 발생하였다.

디렉터리 구조를 확인하고 이름 변경 후 파일 조회가 정상적으로 수행되는 것을 검증하였다.

Details: [Troubleshooting Log - TS-006](troubleshooting.md)

## 6. Lab 04 - Safe File Deletion

### Lab Commands

```bash
rm -v cleanup-lab/temp.log
rm -i cleanup-lab/debug.log
rm -iv cleanup-lab/debug.log

rmdir -v cleanup-lab/empty-dir
rmdir cleanup-lab/old-data

rm -riv cleanup-lab/old-data
rmdir -v cleanup-lab
```

### Verified Results

- 삭제 실습용 cleanup-lab 디렉터리가 제거됨.
- 기존 서버 환경 유지.
- 최종 디렉터리 구조: 7 directories, 10 files.
- 원본 설정 파일과 백업 파일의 SHA-256 기준값 유지.
- 보관 로그 파일 내용 정상 확인.

### Safety Considerations

- 삭제 대상과 작업 경로를 확인한다.
- 중요한 파일의 백업 및 서비스 영향도를 검토한다.
- `rm -i`를 이용하여 삭제 전 확인할 수 있다.
- `rmdir`은 비어 있는 디렉터리만 삭제한다.
- `rm -rf`는 이번 실습에서 실행 대상으로 사용하지 않았다.

개별 삭제 확인 응답 및 의도적인 Directory not empty 오류 출력은 별도 증빙이 확보되지 않았다.

## 7. Lab 05 - Disk Usage Analysis

### Commands

```bash
df -hT /
du -sh .
du -h --max-depth=1 .

wc -c config/server.conf
du -h config/server.conf
du -b config/server.conf

stat -c 'Size=%s Bytes | Blocks=%b | Block unit=%B Bytes' config/server.conf

du -sh config backup data logs | sort -hr
```

### Filesystem Information

| Item | Result |
|---|---|
| Filesystem Type | ext4 |
| Total Size | 1007G |
| Used | 1.5G |
| Available | 955G |
| Usage | 1% |
| Mount Point | / |

WSL2의 가상 파일시스템 측정값이며 Windows 물리 디스크 용량과는 구분한다.

### Directory Usage

| Directory | Usage |
|---|---|
| backup | 36 KiB |
| config | 8 KiB |
| data | 8 KiB |
| logs | 4 KiB |
| Total | 60 KiB |

### File Allocation

| Item | Result |
|---|---|
| Logical Size | 64 Bytes |
| Allocated Blocks | 8 |
| Block Reporting Unit | 512 Bytes |
| Allocated Size | 4096 Bytes |

논리적 파일 크기와 실제 할당된 디스크 공간이 다를 수 있음을 확인하였다.

## 8. Lab 06 - Configuration Backup and Rollback

### Scenario

가상의 서버 설정 파일에 잘못된 포트 설정을 입력하고, 변경 직전 백업을 활용하여 정상 설정으로 복구한다.

### Change Management Workflow

| Phase | Action |
|---|---|
| Pre-check | 정상 설정 및 해시값 확인 |
| Backup | 변경 직전 백업 확보 |
| Change | SERVER_PORT 설정 변경 |
| Validation | diff 및 grep을 이용한 검증 |
| Evidence Preservation | 오류 설정 파일 별도 보존 |
| Rollback | 정상 백업으로 복구 |
| Post-check | 파일 내용 및 무결성 재검증 |

### Backup and Recovery Commands

```bash
cp -ip config/server.conf backup/server-prechange.conf

nano config/server.conf

cp -ip config/server.conf backup/server-invalid.conf

cp -ipv backup/server-prechange.conf config/server.conf
```

### Preserved Invalid Configuration

```text
SERVER_PORT=INVALID
SERVER_NAME=lab-server
ENVIRONMENT=development
```

### Post-incident Analysis

```bash
diff -u backup/server-prechange.conf backup/server-invalid.conf
echo $?

grep -n '^SERVER_PORT=' backup/server-invalid.conf

grep -nE '^SERVER_PORT=[0-9]+$' backup/server-invalid.conf
echo $?
```

### Verified Diff

```diff
@@ -1,3 +1,3 @@
-SERVER_PORT=8080
+SERVER_PORT=INVALID
 SERVER_NAME=lab-server
 ENVIRONMENT=development
```

| Validation | Result |
|---|---|
| Invalid Configuration Diff | Exit Status 1 |
| Invalid Port Format Check | Exit Status 1 |
| Restored Configuration Diff | Exit Status 0 |
| Restored Port Format Check | Exit Status 0 |
| Restored Port | 8080 |

오류 발생 당시의 검증 결과는 복구 전에 확보되지 않았으므로 보존된 오류 설정 파일을 대상으로 사후 분석을 수행하였다.

### SHA-256 Verification

| File | Result |
|---|---|
| config/server.conf | Baseline matched |
| backup/server-prechange.conf | Baseline matched |
| backup/server.conf.bak | Baseline matched |
| backup/server-invalid.conf | Different hash |

Invalid Configuration SHA-256:

```text
9f027377e63d2a8646b0436c01d396201d29ea5f919b21b87c5dd075fc17eb83
```

### Final Directory Structure

```text
.
├── backup
│   ├── archived-logs
│   │   └── application.log
│   ├── config-backup
│   │   └── server.conf
│   ├── conflict.txt
│   ├── report-archived.txt
│   ├── server-invalid.conf
│   ├── server-prechange.conf
│   ├── server-preserved.conf
│   └── server.conf.bak
├── config
│   └── server.conf
├── data
│   ├── conflict.txt
│   └── sample.txt
└── logs
    └── access.log

7 directories, 12 files
```

### Scope and Limitations

- 실제 운영 서비스가 아닌 가상의 설정 파일을 사용하였다.
- 설정값의 숫자 형식을 검증하였으며 포트 범위 및 충돌 여부까지 검증하지는 않았다.
- 파일 기반 Rollback 결과를 검증하였으며 실제 서비스 재시작 및 Health Check는 수행하지 않았다.
- 동일한 파일시스템 내 로컬 백업 실습으로, 독립적인 재해복구 백업과는 구분한다.

## 9. Troubleshooting

| ID | Issue | Status |
|---|---|---|
| TS-006 | No such file or directory | Resolved |

의도적으로 생성한 잘못된 서버 설정은 계획된 장애 대응 시나리오이며 비계획 오류인 TS-006과 구분한다.

## 10. Security Considerations

- 실습 전용 디렉터리를 사용하였다.
- 실제 시스템 설정 파일을 변경하지 않았다.
- 가상의 설정값 및 데이터를 사용하였다.
- 회사 PC의 사용자 계정, Hostname 및 인증 정보를 공개 문서에서 제외하였다.
- 실습 파일과 GitHub 포트폴리오 기록을 분리하였다.

## 11. Key Learnings

- Linux 파일 생성, 복사, 이동 및 삭제 명령어를 활용할 수 있다.
- 파일 내용 및 메타데이터의 차이를 확인할 수 있다.
- SHA-256과 diff를 이용하여 파일 무결성을 검증할 수 있다.
- df와 du를 활용하여 파일시스템 및 디렉터리 사용량을 분석할 수 있다.
- Pipe를 사용하여 여러 명령어를 연결할 수 있다.
- 변경 전 백업, 설정 변경, 오류 분석, Rollback 및 복구 검증 절차를 실습하였다.
- 명령어마다 Exit Status의 의미가 다를 수 있음을 이해하였다.

## 12. Lab Status

| Task | Status |
|---|---|
| File Creation and Identification | Completed |
| File Copy and Backup | Completed |
| File Move and Rename | Completed |
| File Deletion | Final State Verified |
| Disk Usage Analysis | Completed |
| Configuration Backup and Rollback | Completed |
| Troubleshooting | Resolved |

**Day 03 Technical Lab Status: Completed**
