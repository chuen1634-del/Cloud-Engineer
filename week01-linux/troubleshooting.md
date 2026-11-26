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
