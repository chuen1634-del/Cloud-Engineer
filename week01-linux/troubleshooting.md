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

---

# Week 01 - Day 05. 사용자 및 접근 권한 관리 장애 대응

## TS-009. 실습 사용자 및 그룹 미생성

### 1. 장애 개요

- 발생일: 2026-12-02
- 분류: Linux 사용자 및 그룹 관리
- 해결 상태: 해결 완료

### 2. 장애 현상

실습 사용자 및 그룹을 확인하는 과정에서 다음과 같은 오류가 발생하였다.

- No such user: 지정한 사용자가 존재하지 않음
- Unknown user: 사용자 전환 대상이 존재하지 않음
- 사용자 및 그룹 관련 증빙 파일 미생성

### 3. 원인 분석

getent, id, sudo -u 명령어를 활용하여 사용자와 그룹의 존재 여부를 확인하였다.

실습에 필요한 사용자 및 그룹이 생성되지 않은 상태임을 확인하였다.

최초 계정 생성 작업이 누락된 정확한 원인은 확인하지 못하였다.

### 4. 해결 방법

- groupadd를 활용하여 실습 그룹 4개 생성
- useradd를 활용하여 실습 사용자 3명 생성
- usermod -aG를 활용하여 보조 그룹 등록
- getent 및 id 명령어로 구성 결과 확인
- sudo -u를 활용하여 사용자별 명령어 실행 확인

### 5. 해결 결과

| 검증 항목 | 결과 |
|---|---|
| 실습 사용자 | 3명 생성 완료 |
| 실습 그룹 | 4개 생성 완료 |
| 사용자 전환 테스트 | 3명 모두 정상 |
| 비밀번호 상태 | 잠금 상태 확인 |
| 원본 파일 무결성 | 4개 정상 |

### 6. 재발 방지 방안

실습 시작 전에 필요한 사용자, 그룹 및 파일의 존재 여부를 확인한다.

선행 작업이 완료되지 않은 상태에서 최종 검증 명령어를 실행하지 않는다.

---

## TS-010. Sticky Bit 삭제 제한 테스트 결과 불일치

### 1. 장애 개요

- 발생일: 2026-12-03
- 분류: Linux 특수 권한 및 테스트 검증
- 해결 상태: 해결 완료

### 2. 장애 현상

Sticky Bit가 설정된 공유 디렉터리에서 다른 사용자의 파일 삭제를 시도하였다.

삭제가 제한되어야 하지만 종료 상태가 0으로 반환되었다.

```text
Non-owner Delete Exit Code: 0
Protected File Exists Exit Code: 0
```

파일이 남아 있음에도 삭제 명령어가 성공 상태를 반환하는 문제가 발생하였다.

### 3. 원인 분석

rm 명령어가 쓰기 보호된 파일을 삭제하기 전에 사용자에게 삭제 여부를 확인하고 있었다.

삭제 확인 과정에서 실제 삭제 작업이 진행되지 않았을 가능성이 높았다.

따라서 종료 상태만으로는 Sticky Bit에 의해 삭제가 제한되었는지 판단할 수 없었다.

### 4. 해결 방법

가상의 실습용 빈 파일에 한하여 rm -f 옵션을 사용하였다.

```bash
sudo -u labops rm -f -- special/dropbox/dev-protected.txt
```

삭제 확인 메시지를 생략하고 실제 삭제를 시도하도록 변경하였다.

이후 파일의 존재 여부와 종료 상태를 함께 검증하였다.

### 5. 해결 결과

| 검증 항목 | 실제 결과 |
|---|---|
| Sticky Bit 디렉터리 권한 | 1770 |
| 다른 사용자의 파일 삭제 | Exit 1 |
| 보호 파일 존재 확인 | Exit 0 |
| 파일 소유자의 삭제 | Exit 0 |
| 소유자 파일 삭제 완료 확인 | Exit 0 |

이전에 남아 있던 삭제 테스트 파일도 정리하였다.

### 6. 재발 방지 방안

- 자동화 테스트에서는 대화형 입력 발생 여부를 확인한다.
- 종료 상태와 실제 파일 상태를 함께 검증한다.
- 삭제 테스트는 지정된 실습 파일에만 수행한다.
- rm -f는 확인 메시지를 생략하지만 Linux 접근 권한을 무시하지 못한다는 점을 이해한다.

---

## TS-011. SetGID 미적용 및 소유 그룹 상속 실패

### 1. 장애 개요

- 발생일: 2026-12-03
- 분류: Linux 특수 권한 관리
- 해결 상태: 해결 완료

### 2. 장애 현상

공유 디렉터리에 SetGID를 설정한 이후에도 신규 파일의 소유 그룹이 상위 디렉터리의 그룹을 상속받지 못하였다.

| 검증 항목 | 목표 | 오류 발생 당시 |
|---|---|---|
| 공유 디렉터리 권한 | 2770 | 770 |
| 개발자 신규 파일 그룹 | labshared | labdevelopers |
| 운영자 신규 파일 그룹 | labshared | laboperators |

### 3. 원인 분석

stat, id, getent 명령어를 활용하여 디렉터리 권한 및 그룹 구성을 분석하였다.

공유 디렉터리에 SetGID 비트가 설정되지 않은 상태임을 확인하였다.

현재 실습 관리 사용자가 labshared 그룹에 속하지 않아 일반 사용자 권한으로 SetGID를 설정하는 과정에서 해당 비트가 유지되지 않았을 가능성이 있다.

다만 최초 명령어의 실행 과정은 직접 확인하지 못했으므로 정확한 최초 발생 원인은 확정하지 않았다.

### 4. 해결 방법

관리자 권한으로 실습용 공유 디렉터리에 SetGID를 설정하였다.

```bash
sudo chmod 2770 special/shared
```

기존에 생성된 파일은 SetGID 설정 이후에도 소유 그룹이 자동 변경되지 않으므로 실습용 빈 파일을 삭제하고 다시 생성하여 그룹 상속을 검증하였다.

### 5. 해결 결과

| 검증 항목 | 복구 결과 |
|---|---|
| 공유 디렉터리 권한 | 2770 |
| 개발자 기존 파일 그룹 | labdevelopers |
| 운영자 기존 파일 그룹 | laboperators |
| 개발자 신규 파일 그룹 | labshared |
| 운영자 신규 파일 그룹 | labshared |
| 기존 ACL 무결성 | 정상 |
| 원본 파일 무결성 | 정상 |

### 6. 재발 방지 방안

- 특수 권한 설정 이후 stat 명령어로 실제 적용 여부를 확인한다.
- 소유 그룹과 현재 사용자의 그룹 소속을 확인한다.
- SetGID 설정 이후 반드시 신규 파일을 생성하여 검증한다.
- SetGID와 신규 파일의 그룹 쓰기 권한은 별개의 설정임을 이해한다.

---

## TS-012. ACL 메타데이터 상대 경로 비교 오류

### 1. 장애 개요

- 발생일: 2026-12-03
- 최종 자동 검증일: 2026-12-04
- 분류: Shell Script 및 환경 복원 자동화
- 발생 위치: setup.sh
- 해결 상태: 해결 완료

### 2. 장애 현상

GitHub용 실습 데이터를 별도의 경로에 복원하는 과정에서 파일 복사 및 무결성 검사는 완료되었으나 ACL 메타데이터 경로 비교 단계에서 오류가 발생하였다.

```text
ERROR: Metadata paths do not match restored files.
Setup Exit Code: 1
```

오류로 인해 파일 소유권 및 ACL 복원 작업이 수행되지 않았다.

### 3. 원인 분석

diff 명령어를 활용하여 복원 대상 경로 목록과 ACL 메타데이터 경로 목록을 비교하였다.

| 구분 | 경로 표기 방식 |
|---|---|
| 복원 스크립트 | ./app/start.sh |
| ACL 메타데이터 | app/start.sh |

두 경로는 Linux에서 동일한 파일을 가리키지만 diff 명령어는 문자열을 기준으로 비교하기 때문에 서로 다른 데이터로 판단하였다.

최초 작성한 스크립트의 경로 정규화(Path Normalization) 로직이 부족한 것이 원인이었다.

### 4. 최초 수정 및 오류 재발

경로 비교 코드를 수정한 후 다시 복원 작업을 실행하였으나 동일한 오류가 발생하였다.

실행 결과에 기존 경로 형식이 그대로 나타났으며, 오류 메시지에 수정 코드의 주석이 포함되었다.

이를 통해 수동 편집 과정에서 기존 코드가 정상적으로 교체되지 않은 상태임을 파악하였다.

### 5. 해결 방법

기존 setup.sh를 백업하고 Python을 활용하여 문제가 발생한 코드 영역을 교체하는 방법을 적용하였다.

주요 개선 사항은 다음과 같다.

- find 출력에서 불필요한 ./ 접두사 제거
- sed를 활용한 메타데이터 상대 경로 정규화
- LC_ALL=C sort를 활용한 정렬 기준 통일
- 기존 경로 검증 및 덮어쓰기 방지 기능 유지
- 새로운 임시 복원 경로에서 스크립트 재실행

### 6. 해결 결과

| 검증 항목 | 실제 결과 |
|---|---|
| 메타데이터 경로 비교 | 정상 |
| 환경 복원 | Exit 0 |
| 복원 파일 무결성 | 40개 정상 |
| 복원 디렉터리 | 20개 |
| 전체 ACL 및 소유권 비교 | PASS |
| 사용자별 접근 권한 검사 | 36개 통과 |
| 장애 복구 조건 검사 | 10개 통과 |
| 전체 자동 검증 | 56 PASS / 0 FAIL |
| 중복 설치 방지 | Exit 1 |
| 원본 파일 무결성 | 4개 정상 |
| 기존 ACL 비교 | Exit 0 |

중복 설치 시 발생한 Exit 1은 장애가 아니라 기존 환경을 보호하기 위해 의도적으로 실행을 중단한 정상적인 결과이다.

### 7. 재발 방지 방안

- 서로 다른 명령어의 출력 형식을 비교하기 전에 정규화한다.
- 코드 수정 이후 실제 변경 내용을 확인한다.
- bash -n을 활용하여 스크립트 문법을 검사한다.
- 오류가 발생한 기능을 독립적으로 검증한 후 전체 스크립트를 실행한다.
- 기존 환경을 덮어쓰지 않도록 독립적인 테스트 경로를 사용한다.

---

## Day 05. 장애 대응 종합 결과

| 장애 ID | 장애 유형 | 핵심 해결 기술 | 상태 |
|---|---|---|---|
| TS-009 | 사용자 및 그룹 미생성 | useradd, groupadd, getent | 해결 완료 |
| TS-010 | 삭제 테스트 결과 불일치 | rm -f, 파일 존재 여부 검증 | 해결 완료 |
| TS-011 | SetGID 그룹 상속 실패 | chmod 2770, stat | 해결 완료 |
| TS-012 | 상대 경로 비교 오류 | diff, awk, sed, Python | 해결 완료 |

### 핵심 학습 내용

Linux 권한 문제는 단순히 chmod를 실행하여 해결하는 것이 아니다.

사용자와 그룹 구성, 파일 소유권, ACL, 특수 권한, 상위 디렉터리의 접근 권한을 종합적으로 분석해야 한다.

자동화 스크립트에서 발생한 오류는 시스템 자체의 문제인지, 스크립트 로직의 문제인지, 테스트 방식의 문제인지 구분해야 한다.

장애 해결 이후에는 정상 동작뿐 아니라 기존 데이터의 무결성과 보안 정책이 유지되는지 함께 검증해야 한다.

### 검증 범위 및 한계

모든 장애 대응은 가상의 Linux 실습 환경에서 수행하였다.

실제 운영 서버의 장애 대응 경험과는 구분하며, 최초 오류 발생 과정이 확인되지 않은 부분은 추정 원인으로 기록하였다.
