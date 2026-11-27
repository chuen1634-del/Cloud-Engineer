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
