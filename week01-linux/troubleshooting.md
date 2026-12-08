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


---

# Week 01 - Day 06. Linux 통합 운영 및 자동화 장애 대응

## TS-013. df 명령어 옵션 충돌

### 1. 장애 개요

- 발생 단계: Part 3. 시스템 리소스 분석
- 분류: Command Option Error
- 해결 상태: 해결 완료

### 2. 장애 현상

파일시스템의 Inode 사용량을 조회하는 과정에서
df 명령어의 -i 옵션과 --output 옵션을 함께 사용하여
명령어 실행 오류가 발생하였다.

### 3. 원인 분석

GNU df에서는 -i 옵션과 --output 옵션을
동시에 사용할 수 없다.

출력 대상 항목을 직접 지정하려면 --output 옵션에서
Inode 관련 필드를 선택해야 한다.

### 4. 해결 방법

다음 명령어를 사용하여 Inode 정보를 조회하였다.

```bash
LC_ALL=C df --output=itotal,iused,iavail,ipcent .
```

### 5. 해결 결과

- 전체 Inode 개수 조회 정상
- 사용 중인 Inode 개수 조회 정상
- 사용 가능한 Inode 개수 조회 정상
- Inode 사용률 조회 정상

실제 시스템 리소스 측정값은 공개 자료에서 제외한다.

### 6. 재발 방지 방안

- 명령어 옵션 간 호환성을 확인한다.
- man 및 --help를 활용하여 사용 방법을 확인한다.
- 자동화에 필요한 출력 항목만 지정한다.


## TS-014. 프로세스 종료 상태 확인 문제

### 1. 장애 개요

- 발생 단계: Part 3. 시스템 리소스 분석
- 분류: Process Exit Status
- 해결 상태: 해결 완료

### 2. 장애 현상

백그라운드 애플리케이션의 종료 상태를 확인하는
과정에서 wait 명령어가 Exit 130을 반환하였다.

이후 프로세스 종료 상태와 애플리케이션 완료 로그를
추가 확인하였다.

### 3. 원인 분석

Exit 130은 일반적으로 SIGINT와 관련된 종료 상태이다.

그러나 wait 명령어 자체가 시그널에 의해 중단된 경우와
실제 자식 프로세스가 종료된 경우를 구분해야 한다.

최초 Exit 130이 발생한 정확한 시그널 전달 과정은
확인되지 않았다.

### 4. 해결 방법

- ps를 사용하여 프로세스 존재 여부 확인
- wait의 종료 상태 재확인
- 애플리케이션 완료 로그 확인
- Heartbeat 기록과 실행 결과 비교

### 5. 해결 결과

후속 실행에서 Exit 0과 애플리케이션 완료 기록을
확인하였다.

프로세스의 실제 업무 처리 완료 여부는 종료 상태와
애플리케이션 로그를 함께 확인해야 함을 학습하였다.

### 6. 재발 방지 방안

- wait 직후 종료 상태를 별도 변수에 저장한다.
- 프로세스 존재 여부와 종료 상태를 구분한다.
- 실행 완료 로그 및 업무 결과를 함께 검증한다.


## TS-015. SHA-256 검사 권한 부족

### 1. 장애 개요

- 발생 단계: 실습 데이터 무결성 재검증
- 분류: Permission / Integrity
- 해결 상태: 해결 완료

### 2. 장애 현상

역할별 파일 접근 권한을 적용한 실습 환경에서
일반 사용자 권한으로 SHA-256 검사를 수행할 때
일부 파일을 읽을 수 없는 문제가 발생하였다.

### 3. 원인 분석

sha256sum은 파일 내용을 읽어 해시값을 계산한다.

검사 실행 계정에 읽기 권한이 없다면
파일 내용이 정상이어도 무결성 검사를 수행할 수 없다.

이는 파일 손상과 별개의 접근 권한 문제이다.

### 4. 해결 방법

실습 환경의 접근 권한 정책을 유지하면서
필요한 검사에만 관리자 권한을 사용하였다.

```bash
sudo sha256sum -c reports/source-checksums.sha256
```

### 5. 해결 결과

- 무결성 검사 정상 수행
- 기존 파일 내용 유지
- 역할별 접근 권한 정책 유지

### 6. 재발 방지 방안

- 검사 실행 계정의 접근 권한을 확인한다.
- 파일 손상과 파일 읽기 실패를 구분한다.
- 무결성 검사만을 위해 업무 권한을 완화하지 않는다.
- 관리자 권한은 필요한 작업에 한정한다.


## TS-016. Shebang 위치 오류

### 1. 장애 개요

- 발생 단계: Part 5. 설정 파일 및 권한 통합 관리
- 분류: Script Interpreter
- 해결 상태: 해결 완료

### 2. 장애 현상

운영 실습 계정으로 애플리케이션을 직접 실행할 때
다음 오류가 발생하였다.

```text
Illegal option -o pipefail
```

직접 실행의 종료 상태는 Exit 2였다.

### 3. 원인 분석

스크립트의 첫 번째 줄이 빈 줄이었으며
Shebang이 두 번째 줄에 작성되어 있었다.

Shebang은 실행 파일의 첫 번째 바이트부터
정상적으로 시작해야 한다.

첫 번째 줄의 빈 줄로 인해 Bash 인터프리터가
정상적으로 지정되지 않았다.

Bash가 아닌 Shell에서 실행되어 pipefail 옵션이
인식되지 않았을 가능성이 높다.

실제 인터프리터 전환 과정은 추적하지 않았다.

### 4. 해결 방법

먼저 Bash 인터프리터를 직접 지정하여
애플리케이션 실행 여부를 확인하였다.

이후 별도의 복제 환경에서 첫 번째 빈 줄을 제거하고
Shebang을 첫 번째 줄에 배치하였다.

```bash
#!/usr/bin/env bash
```

원본 스크립트와 최초 오류 상태는 그대로 보존하였다.

### 5. 해결 결과

| 검증 항목 | 결과 |
|---|---|
| 최초 직접 실행 | Exit 2 |
| Bash 명시 실행 | Exit 0 |
| 수정된 복제 파일 직접 실행 | Exit 0 |
| 정상 Heartbeat | 12개 |
| 정상 재고 합계 | 650개 |
| 원본 SHA-256 검사 | PASS |

### 6. 재발 방지 방안

- Shebang이 반드시 첫 번째 줄에 위치하도록 작성한다.
- Bash 문법 검사와 실제 직접 실행 검사를 구분한다.
- 인터프리터 오류와 접근 권한 오류를 구분한다.
- 수정 전후 원본 파일의 무결성을 검증한다.


## TS-017. Shell 세션 종료

### 1. 장애 개요

- 발생 단계: Part 6. 설정값 오류 대응
- 분류: Shell Session
- 해결 상태: 해결 완료

### 2. 장애 현상

장애 원인을 설명하기 위한 예시 코드의 exit 명령어를
현재 Terminal에 직접 실행하여 Shell 세션이 종료되었다.

이에 따라 기존 환경 변수 및 최초 실행의 종료 상태를
이전 세션에서 추가 확인할 수 없게 되었다.

### 3. 원인 분석

exit 명령어는 현재 Shell을 종료한다.

설명용 코드와 Terminal 실행용 코드의 구분이
충분하지 않았던 것이 직접적인 원인이었다.

### 4. 해결 방법

- Ubuntu Terminal 재접속
- 기존 실습 디렉터리 존재 여부 확인
- 실습 환경 변수 재설정
- 원본 파일 및 기존 장애 상태 확인
- 동일 장애 조건 재검증
- Subshell을 이용한 검증 코드 구성

### 5. 해결 결과

| 검증 항목 | 결과 |
|---|---|
| 기존 실습 환경 | 보존 |
| 비정상 설정값 재검증 | Exit 1 |
| 정상 설정 복원 | 완료 |
| 복구 후 애플리케이션 실행 | Exit 0 |
| 기존 원본 무결성 | PASS |

최초 실행의 종료 상태는 유실되었으므로
재검증 결과를 기준으로 기록하였다.

### 6. 재발 방지 방안

- 설명용 코드와 실행용 코드를 명확하게 구분한다.
- 현재 Shell에서 불필요한 exit 실행을 피한다.
- 자동 검증 로직은 필요한 경우 Subshell로 격리한다.
- 중요한 실행 결과를 파일에 저장한다.


## TS-018. AWK 표현식 구문 오류

### 1. 장애 개요

- 발생 단계: Part 7. Health Check v0.5 개발
- 분류: Embedded AWK Syntax
- 해결 상태: 해결 완료

### 2. 장애 현상

CSV 헤더 검사 기능 구현 이후 AWK 구문 오류가
발생하였으며 데이터 검사에 실패하였다.

Health Check에서는 데이터 파일을 읽을 수 없다는
오류로 표시되었다.

### 3. 원인 분석

AWK 비교 표현식을 여러 줄로 작성하는 과정에서
사용 중인 AWK가 해당 구문을 정상적으로 처리하지
못하였다.

Bash 문법 검사는 통과했지만 내부에 포함된
AWK 프로그램의 문법까지 검증하지는 못하였다.

### 4. 해결 방법

CSV 헤더 비교 표현식을 한 줄로 변경하였다.

```awk
header_ok = ($0 == "ITEM_ID,ITEM_NAME,QUANTITY")
```

수정 이후 정상 데이터 검사를 다시 실행하였다.

### 5. 해결 결과

- Bash 문법 검사: Exit 0
- CSV 헤더 검사: PASS
- 업무 데이터 및 로그 검사: 8/8 PASS
- 데이터 검사 종료 상태: Exit 0

### 6. 재발 방지 방안

- Bash 문법 검사 이후 내부 AWK 기능을 별도로 실행한다.
- 복잡한 표현식은 작은 단위로 검증한다.
- 데이터 접근 실패와 데이터 처리 오류를 구분한다.

현재 스크립트의 데이터 읽기 실패 메시지는
내부 AWK 실행 오류까지 포함할 수 있다는 한계가 있다.


## TS-019. 실습 환경 변수 미설정

### 1. 장애 개요

- 발생 단계: Part 7. Health Check v0.5 검증
- 분류: Environment Variable
- 해결 상태: 해결 완료

### 2. 장애 현상

Health Check 자동 탐지 환경을 가리키는 HC_LAB
변수가 설정되지 않아 대상 디렉터리 검사가 실패하였다.

### 3. 원인 분석

Shell에서 설정한 변수는 현재 세션에 의존한다.

새로운 세션에서 이전에 설정한 변수가 자동으로
유지된다고 가정한 것이 원인이었다.

### 4. 해결 방법

- 기존 실습 환경 존재 여부 확인
- 실제 실습 경로 확인
- HC_LAB 및 INC_LAB 변수 재설정
- 대상 경로 검사 후 Health Check 재실행

### 5. 해결 결과

| 검증 항목 | 결과 |
|---|---|
| 대상 디렉터리 | 정상 |
| 파일 및 권한 검사 | 12/12 PASS |
| 업무 데이터 및 로그 검사 | 8/8 PASS |
| 최종 종료 상태 | Exit 0 |

### 6. 재발 방지 방안

- 스크립트 실행 전 필수 변수 존재 여부를 확인한다.
- 환경 변수와 대상 디렉터리를 함께 검증한다.
- 실행 경로를 명시적인 인자로 전달한다.
- 실제 시스템 절대 경로는 공개 문서에서 제외한다.


## TS-020. sudo 비대화형 인증 실패

### 1. 장애 개요

- 발생 단계: Part 7. LAB-INC-011 자동 탐지
- 분류: Sudo Authentication
- 해결 상태: 해결 완료

### 2. 장애 현상

Silent Failure 자동 탐지 검증 실행 초기에
다음 오류가 발생하였다.

```text
sudo: a password is required
```

검증은 Exit 1로 종료되었으며 증빙 파일 저장은
정상적으로 수행되었다.

### 3. 원인 분석

sudo -n은 비밀번호 입력을 요청하지 않는
비대화형 실행 옵션이다.

실행 당시 유효한 sudo 인증 상태가 확보되지 않아
관리자 권한 검사가 실패하였다.

인증 유효시간 만료 가능성이 있으나 최초 인증이
실패한 정확한 원인은 확인되지 않았다.

### 4. 해결 방법

최초 실패 증빙을 별도 파일로 보존하였다.

이후 sudo 인증을 갱신하고 관리자 및 운영 계정
접근 여부를 검증하였다.

```bash
sudo -v
sudo -n true
sudo -n -u labops true
```

기존 데이터 및 로그가 변경되지 않았음을 확인한 후
Silent Failure 검증을 다시 실행하였다.

### 5. 해결 결과

| 검증 항목 | 결과 |
|---|---|
| 관리자 인증 | Exit 0 |
| 운영 계정 접근 | Exit 0 |
| 초기 로그 | 98개 |
| 최종 로그 | 126개 |
| LAB-INC-011 자동 탐지 | PASS |
| 통합 검증 | Exit 0 |
| 증빙 저장 | Exit 0 |

### 6. 재발 방지 방안

- 관리자 권한이 필요한 작업 직전에 인증을 갱신한다.
- 비대화형 명령어 실행 가능 여부를 사전 확인한다.
- 중간 실패 시 기존 상태를 확인한 후 재실행한다.
- sudoers의 영구적인 권한 완화는 수행하지 않는다.


## TS-021. Legacy 버전 회귀 테스트 조건 오류

### 1. 장애 개요

- 발생 단계: Part 7. v1.0 최종 회귀 테스트
- 분류: Test Case Design Defect
- 해결 상태: 해결 완료

### 2. 장애 현상

최종 회귀 테스트 31개 중 v0.1 백업 스크립트의
버전 선언 검사 1개가 실패하였다.

```text
Total Verification Checks: 31
Passed Verification Checks: 30
Failed Verification Checks: 1
V1.0 Final Regression: FAIL
```

### 3. 원인 분석

최초 회귀 테스트에서는 모든 백업 버전에
VERSION 변수가 존재한다고 가정하였다.

그러나 v0.1은 기본 결과 집계 기능을 구현한
최초 버전이며 VERSION 변수가 존재하지 않았다.

v0.2부터 VERSION 변수를 사용하였다.

v0.1의 실제 기본 기능과 Bash 문법은 정상이었다.

따라서 확인된 오류는 스크립트 기능 자체가 아니라
검증 대상의 구조를 고려하지 않은 테스트 조건이었다.

### 4. 해결 방법

- v0.1 원본 백업 유지
- 최초 회귀 테스트 실패 증빙 보존
- Legacy 버전 전용 검증 함수 구현
- VERSION 선언이 없는 구조 확인
- 기본 PASS, WARN, FAIL 기능 실행 검증
- 독립 회귀 테스트 스크립트 구성

추가한 검증 스크립트:

```text
scripts/health-check-regression.sh
```

### 5. 해결 결과

| 검증 항목 | 최초 | 개선 이후 |
|---|---|---|
| 회귀 테스트 | 30/31 | 31/31 |
| v0.1 구조 검사 | FAIL | PASS |
| v0.1 기본 기능 | 정상 | 정상 |
| 최종 종료 상태 | Exit 1 | Exit 0 |
| 증빙 저장 | Exit 0 | Exit 0 |

```text
Total Verification Checks: 31
Passed Verification Checks: 31
Failed Verification Checks: 0
V1.0 Final Regression: PASS
```

### 6. 재발 방지 방안

- 버전별 개발 구조에 맞는 테스트 조건을 정의한다.
- 테스트 실패와 프로그램 결함을 구분한다.
- 검증 통과만을 목적으로 원본 백업을 수정하지 않는다.
- 최초 실패 증빙과 개선 이후 증빙을 모두 보존한다.
- 반복 검증 코드를 독립적인 스크립트로 관리한다.

---

## Day 06. 장애 대응 종합 결과

| 장애 ID | 장애 유형 | 핵심 해결 기술 | 상태 |
|---|---|---|---|
| TS-013 | df 옵션 충돌 | df --output | 해결 완료 |
| TS-014 | 프로세스 종료 상태 확인 | ps, wait, 로그 분석 | 해결 완료 |
| TS-015 | 무결성 검사 권한 부족 | sudo, sha256sum | 해결 완료 |
| TS-016 | Shebang 위치 오류 | 인터프리터 명시 및 복제 파일 수정 | 해결 완료 |
| TS-017 | Shell 세션 종료 | Subshell, 환경 변수 재설정 | 해결 완료 |
| TS-018 | AWK 구문 오류 | 비교 표현식 수정 | 해결 완료 |
| TS-019 | 환경 변수 미설정 | 대상 경로 사전 검증 | 해결 완료 |
| TS-020 | sudo 인증 실패 | sudo -v, sudo -n | 해결 완료 |
| TS-021 | 회귀 테스트 조건 오류 | Legacy Validation | 해결 완료 |

### 핵심 학습 내용

Linux 환경에서 발생한 오류는 명령어 사용 문제,
프로세스 상태, 권한 정책, 실행 환경, 스크립트 로직,
테스트 조건 등 여러 영역으로 구분할 수 있다.

오류 메시지만으로 원인을 단정하지 않고
실제 시스템 상태와 실행 결과를 비교해야 한다.

장애 복구 이후에는 정상 동작뿐 아니라
원본 데이터, 기존 권한 및 로그 보존 여부를
함께 검증해야 한다.

### 검증 범위 및 한계

Day 06의 Troubleshooting 기록 9건은 학습 과정에서
발생한 기술적 오류를 분석하고 해결한 결과이다.

별도로 수행한 LAB-INC-007~011은 의도적으로 구성한
가상 운영 장애 시나리오이다.

본 기록은 실제 상용 서버의 장애 대응 경험이 아니다.

최초 오류의 정확한 발생 과정이 확인되지 않은 경우
확인된 사실과 추정 원인을 구분하여 작성하였다.

최종 회귀 테스트 31개에는 실제 기능 실행과
기존 검증 증빙 확인이 함께 포함된다.

---

## TS-022. Git Whitespace Check 오류

### 1. 장애 개요

- 발생 단계: Part 8. GitHub 공개 산출물 검증
- 분류: Code Formatting / Quality Assurance
- 해결 상태: 해결 완료

### 2. 장애 현상

Health Check v1.0의 기능 검증은 정상적으로
완료되었으나 Git 변경사항의 공백 검사에서
들여쓰기 오류가 발견되었다.

```text
health-check.sh:404: space before tab in indent.
Diff Check Exit Code: 2
```

### 3. 원인 분석

AWK 프로그램의 들여쓰기 영역에 Space와 Tab이
혼용되어 Git 공백 검사 조건을 충족하지 못하였다.

Bash 문법 및 기능 오류와는 구분되는
코드 형식 관리 문제이다.

### 4. 해결 방법

- 수정 대상 코드 및 원본 파일 확인
- 수정 전 스크립트 별도 보존
- sed를 활용하여 대상 줄의 들여쓰기 정규화
- 로컬 스크립트와 Git 저장소 복사본 일치 확인
- Bash 문법 및 Git 공백 검사 수행
- 독립 회귀 테스트 스크립트 재실행

### 5. 해결 결과

| 검증 항목 | 수정 전 | 수정 후 |
|---|---|---|
| Git 공백 검사 | Exit 2 | Exit 0 |
| Health Check 버전 | 1.0 | 1.0 |
| 회귀 테스트 | 31/31 | 31/31 |
| 원본 무결성 | PASS | PASS |
| 원본 로그 | 59개 | 59개 |
| 장애 대응 로그 | 98개 | 98개 |
| 자동 탐지 로그 | 126개 | 126개 |

수정 이후 회귀 테스트 결과는 별도 증빙으로
저장하여 이전 검증 결과를 보존하였다.

### 6. 재발 방지 방안

- 코드 들여쓰기 기준을 일관되게 유지한다.
- cat -A를 활용하여 숨은 공백 문자를 확인한다.
- Git Commit 이전 git diff --check를 수행한다.
- 코드 형식 수정 이후에도 기능 회귀 검증을 수행한다.
- 기능 검사와 코드 품질 검사를 구분한다.

## Day 06. 추가 오류 대응 결과

TS-022 해결에 따라 Day 06의 누적 Troubleshooting
기록은 TS-013부터 TS-022까지 총 10건이다.

Week 01 전체 누적 Troubleshooting 기록은 22건이다.
