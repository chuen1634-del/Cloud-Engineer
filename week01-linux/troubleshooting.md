# Troubleshooting Log

## TS-001: Command not found

| Item | Description |
|---|---|
| Lab | Week 01 - Day 01 / Part 6 |
| Category | Linux Shell |
| Status | Resolved |

### 1. Symptom

```text
On: command not found
nothing: command not found
```

### 2. Root Cause

Git 상태 확인 명령어의 예상 출력 결과를 Linux Shell에 직접 입력하였다.

Shell이 입력된 문장의 첫 번째 단어를 명령어로 해석하면서 오류가 발생하였다.

### 3. Resolution

실제 Git 상태 확인 명령어를 실행하였다.

```bash
git status
```

### 4. Verification

```text
On branch main
nothing to commit, working tree clean
```

정상적인 Git 상태 확인 결과가 출력되었다.

### 5. Key Learning

- 명령어와 실행 결과를 구분해야 한다.
- command not found는 Shell이 입력된 명령어를 찾지 못했을 때 발생한다.
- 이번 오류는 기존 Git Commit에 영향을 주지 않았다.

## TS-002: GitHub Authentication Failed

- **증상:** Authentication failed
- **원인:** GitHub HTTPS Git 작업에 유효한 인증 정보가 제공되지 않음.
- **해결 방법:** Fine-grained Personal Access Token을 이용하여 인증.
- **보안 조치:** 특정 Repository에 필요한 최소 권한 설정.
- **검증 결과:** GitHub 인증 및 Push 성공.
- **상태:** Resolved

## TS-003: Push Rejected (Fetch First)

- **증상:** main -> main (fetch first)
- **원인:** Local과 Remote Repository가 독립적인 초기 Commit을 가지고 있었음.
- **분석 방법:**
  - `git fetch origin`
  - `git log --oneline --graph --all`
  - `git ls-tree -r --name-only origin/main`
- **해결 방법:** `git merge origin/main --allow-unrelated-histories`
- **검증 결과:** 기존 Commit 이력을 보존하고 GitHub Push 성공.
- **상태:** Resolved

## TS-004: Merge Conflict

- **증상:** CONFLICT (add/add): Merge conflict in README.md
- **원인:** Local과 Remote에서 동일한 이름의 README.md를 독립적으로 생성함.
- **해결 방법:** 로컬 README 선택, 충돌 해결 및 Merge Commit 생성.
- **Merge Commit:** 13c5703
- **검증 결과:** Working tree clean 및 원격 저장소 동기화 확인.
- **상태:** Resolved

## TS-005: Credential Exposure

- **증상:** 실습 과정에서 인증 토큰을 부적절한 위치에 공유함.
- **위험:** 제3자가 인증 정보를 이용하여 Repository에 접근할 수 있음.
- **해결 방법:** 노출된 PAT 재생성 및 기존 토큰 무효화 조치.
- **예방 방법:** 인증 정보를 문서, 로그, 대화창, 소스 코드에 기록하지 않음.
- **학습 개념:** Credential Rotation, Principle of Least Privilege.
- **상태:** Token regeneration completed (user confirmed).

## Key Learnings

- 인증 오류와 Git Commit 이력 충돌을 구분한다.
- 원격 변경사항을 먼저 확인하고 병합을 수행한다.
- Force Push 없이 기존 Commit 이력을 보존한다.
- Merge Conflict 해결 후 Git 상태를 검증한다.
- 인증 정보 노출 시 즉시 폐기하거나 재생성한다.

## TS-006: No Such File or Directory

### Incident Information

| Item | Description |
|---|---|
| Date | 2026-11-27 |
| Lab | Week 01 - Day 03 |
| Category | Linux Filesystem |
| Severity | Low |
| Status | Resolved |

### Symptom

```text
cat: backup/archived-logs/application.log: No such file or directory
```

### Diagnosis

`tree -a` 명령어를 통해 실제 파일 위치를 확인하였다.

Requested Path:

```text
backup/archived-logs/application.log
```

Actual Path:

```text
backup/logs/application.log
```

파일은 삭제되지 않았으며 디렉터리 이름이 예상한 이름과 달랐다.

### Root Cause

실제 디렉터리 경로와 파일 조회 명령어에 지정한 경로의 불일치.

디렉터리 이름 변경이 누락된 구체적인 원인은 확인되지 않았다.

### Resolution Procedure

```bash
pwd
ls -ld backup/logs
cat backup/logs/application.log

mv -ivT backup/logs backup/archived-logs

tree -a
cat backup/archived-logs/application.log
```

### Verified Result

```text
STATUS=success
```

| Verification | Result |
|---|---|
| Directory Rename | Confirmed |
| File Accessibility | Success |
| Directory Count | 7 |
| File Count | 10 |
| Data Loss | No loss observed in verified files |

### Preventive Measures

- 파일 조회 오류 발생 시 실제 경로부터 확인한다.
- `pwd`, `ls`, `tree`를 활용하여 현재 상태를 파악한다.
- `mv -v`를 이용하여 이름 변경 결과를 확인한다.
- 목적지 디렉터리 존재 여부와 덮어쓰기 위험을 검토한다.
- 변경 후 실제 파일 접근이 가능한지 재검증한다.

### Key Learning

오류 발생 시 전체 실습을 반복하지 않고 현재 상태와 목표 상태의 차이를 분석하여 필요한 부분만 수정한다.

**Status: Resolved**

## TS-007: Missing Analysis Output Files

### Incident Information

| Item | Description |
|---|---|
| Date | 2026-11-30 |
| Lab | Week 01 - Day 04 |
| Category | Linux File Operations |
| Severity | Low |
| Status | Resolved |

### Symptom

wc: 'reports/*.log': No such file or directory

cat: reports/inventory-errors.log: No such file or directory

### Diagnosis

tree -a 명령어를 이용하여 디렉터리 구조를 확인하였다.

reports 디렉터리는 존재하였으나 내부에 분석 결과 파일이 존재하지 않았다.

원본 Access Log 20줄과 Error Log 10줄은 정상적으로 유지되었다.

### Root Cause

조회 대상 분석 결과 파일 부재.

파일 생성 단계가 최초에 누락된 구체적인 이유는 확인되지 않았다.

### Resolution

grep 검색 결과를 출력 리다이렉션으로 저장하여 다음 파일을 생성하였다.

- reports/http-5xx.log
- reports/error-events.log
- reports/inventory-errors.log

### Verified Results

| File | Lines |
|---|---:|
| http-5xx.log | 4 |
| error-events.log | 4 |
| inventory-errors.log | 3 |
| Total | 11 |

분석 결과 파일 3개가 생성되었으며 재고관리 API 오류 3건의 내용을 정상적으로 조회하였다.

원본 로그의 줄 수는 변경되지 않았다.

### Preventive Measures

- 결과 파일 생성 단계와 검증 단계를 구분한다.
- 리다이렉션 실행 후 파일 존재 여부를 확인한다.
- wc 및 cat을 이용해 생성 파일의 내용과 줄 수를 검증한다.
- 오류 발생 시 전체 환경을 재구축하기 전에 실제 파일 상태를 확인한다.

### Key Learning

동일한 No such file or directory 오류라도 파일의 경로 불일치와 파일 자체의 부재를 구분해야 한다.

**Status: Resolved**

## TS-008: Synthetic Log Files Excluded from Git Staging

### Incident Information

| Item | Description |
|---|---|
| Date | 2026-12-02 |
| Lab | Week 01 - Day 04 |
| Category | Git / Version Control |
| Severity | Medium |
| Status | Resolved |

### Symptom

Git Staging contained 23 files instead of the expected 32 files.

Only 15 of the 24 sample files were registered.

Nine synthetic log files were excluded.

### Diagnosis

The following commands were used:

- git status --short --ignored
- git check-ignore -v
- git diff --cached --name-only
- git ls-files

The excluded files were displayed with the ignored status.

### Root Cause

The existing *.log rule on line 20 of .gitignore excluded synthetic log files from Git Staging.

Git was operating according to its configured ignore policy.

### Resolution

Only the nine reviewed synthetic log files were registered using git add -f with explicitly specified file paths.

The original .gitignore configuration was preserved.

### Verified Results

| Item | Before | After |
|---|---:|---:|
| Staged Files | 23 | 32 |
| Sample Files | 15 | 24 |
| Missing Sample Files | 9 | 0 |

### Post-Resolution Verification

- Exported tracked files using git checkout-index.
- Verified setup.sh and verify.sh syntax.
- Verified all 24 sample files using SHA-256.
- Confirmed overwrite protection with exit status 1.
- Confirmed data preservation with exit status 0.

### Preventive Measures

- Review ignored files before committing.
- Compare expected and staged file counts.
- Inspect the rules responsible for excluded files.
- Avoid forcing all ignored files into Git.
- Perform restoration tests using Git Index contents rather than only local working files.

### Key Learning

Successful local execution does not guarantee that all required files are included in a Git repository.

Repository completeness must be verified separately.

**Status: Resolved**
