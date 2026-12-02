# Day 04 - Lab Restoration Test Report

## 1. Test Overview

| Item | Description |
|---|---|
| Test Date | 2026-12-02 |
| Environment | Ubuntu 24.04 LTS / WSL2 |
| Test Target | Day 04 Reproducible Linux Lab |
| Test Method | Git Index-based Environment Restoration |
| Test Data | Synthetic Logs and Configurations |

## 2. Test Objective

Git Index에 등록된 실습 데이터를 별도의 디렉터리로 추출하고, 환경 복원 및 검증 스크립트의 정상 동작 여부를 확인한다.

기존 디렉터리에 대한 덮어쓰기 방지 기능과 데이터 무결성 유지 여부도 검증한다.

## 3. Test Results

| Test ID | Test Item | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| TEST-01 | Git Staging | 32 files / 24 sample files | 32 / 24 | PASS |
| TEST-02 | Script Syntax | Exit 0 / 0 | Exit 0 / 0 | PASS |
| TEST-03 | Lab Verification | Exit 0 | Exit 0 | PASS |
| TEST-04 | Overwrite Protection | Exit 1 | Exit 1 | PASS |
| TEST-05 | Data Preservation | Exit 0 | Exit 0 | PASS |

## 4. Integrity Verification

| Item | Expected | Actual |
|---|---:|---:|
| Sample Files | 24 | 24 |
| Report Files | 16 | 16 |
| SHA-256 Verified Files | 24 | 24 |
| Integrity Failures | 0 | 0 |

All sample files passed SHA-256 integrity verification.

## 5. Overwrite Protection

An existing restored lab directory was supplied to setup.sh.

The script rejected the operation with exit status 1.

Subsequent verification confirmed that all existing files were preserved.

## 6. Troubleshooting

During Git Staging, nine synthetic log files were excluded by the existing *.log rule in .gitignore.

The excluded files were identified using git status --ignored and git check-ignore.

Only the explicitly reviewed synthetic files were force-staged.

The original ignore rules were preserved.

Reference: TS-008.

## 7. Test Evidence

[Verification Output](verification-output.txt)

## 8. Limitations

- The test was performed in a separate directory on the existing Ubuntu environment.
- Restoration on a different physical computer has not yet been verified.
- The scripts restore and verify a completed lab snapshot.
- A live web server or database was not deployed.

## 9. Conclusion

All five submitted test scenarios passed.

The Git Index-based lab snapshot was verified successfully, including file integrity, file counts, selected analysis metrics, and overwrite protection.

**Test Status: PASS — 5/5**
