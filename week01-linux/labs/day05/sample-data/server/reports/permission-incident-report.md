# Linux Permission Incident Analysis

## 1. Overview

- Lab: Week 01 - Day 05 - Part 7
- Category: Linux Access Control and Troubleshooting
- Environment: Ubuntu / WSL2
- Scope: Isolated synthetic permission lab
- Status: Pending final verification

## 2. Objective

Linux 파일 권한, 소유권, ACL 및 상위 디렉터리 접근 권한과 관련된 장애를 재현하고 원인을 분석한다.

최소 권한 원칙을 적용하여 장애를 복구하고 기존 데이터 및 접근 정책이 유지되는지 검증한다.

## 3. Incident Analysis

| Incident ID | Symptom | Designed Root Cause | Recovery Action |
|---|---|---|---|
| LAB-INC-002 | Application execution failure | Missing execute permission | chmod u+x |
| LAB-INC-003 | Operator access failure | Incorrect ownership | chgrp / chown |
| LAB-INC-004 | ACL access failure | Restrictive ACL mask | setfacl |
| LAB-INC-005 | File access failure | Missing directory traversal permission | Directory ACL |
| LAB-INC-006 | Shared group mismatch | Missing SetGID bit | chmod 2770 |

## 4. Troubleshooting Process

1. Reproduce the permission failure.
2. Inspect error messages and exit codes.
3. Check file permissions and ownership.
4. Verify user identity and group membership.
5. Inspect ACL entries and parent directory permissions.
6. Apply the minimum required changes.
7. Verify recovery and access restrictions.
8. Check original data integrity.

## 5. Verification

Test evidence: [Incident Recovery Test](incident-recovery-test.txt)

| Verification Item | Target |
|---|---|
| Recovery Tests | 10 PASS |
| Failed Tests | 0 |
| Original File Integrity | 4 files OK |
| Original ACL Comparison | Exit 0 |

Actual results must be recorded after final verification.

## 6. Preventive Measures

- Avoid unrestricted permission changes such as chmod 777.
- Validate file ownership and group membership.
- Inspect effective ACL permissions and masks.
- Check parent directory traversal permissions.
- Validate SetGID configuration before creating shared files.
- Preserve original data and access control policies during troubleshooting.

## 7. Limitations

All incidents were designed for an isolated synthetic lab.

The application script prints a test message and does not represent a deployed production service.

The recovery tests verify selected permission conditions rather than the availability of a production application.

## 8. Conclusion

Final assessment pending verification of recovery tests, original file integrity, and ACL preservation.

# Linux Permission Incident Analysis

## 1. Overview

| Item | Description |
|---|---|
| Date | 2026-12-03 |
| Lab | Week 01 - Day 05 |
| Environment | Ubuntu 24.04 LTS / WSL2 |
| Category | Linux Access Control and Troubleshooting |
| Scope | Synthetic Inventory Server Lab |
| Status | Recovery Verification Passed |

## 2. Objective

Linux 파일 권한, 소유권, ACL Mask, 디렉터리 접근 권한 및 SetGID 관련 장애를 재현하고 최소 권한 원칙에 따라 복구한다.

복구 이후 정상 접근뿐 아니라 불필요한 접근 제한과 기존 데이터 무결성도 함께 검증한다.

## 3. Incident Analysis

### LAB-INC-002: Application Execution Failure

- Designed Cause: 실행 권한 누락
- Diagnosis: stat, test -x
- Recovery: chmod u+x
- Final Permission: 740
- Verified Result: 개발자 애플리케이션 실행 성공

### LAB-INC-003: Incorrect File Ownership

- Designed Cause: 운영자 업무 권한과 파일 소유권 불일치
- Diagnosis: stat, id
- Recovery: chgrp, chown
- Final Owner: labops
- Final Group: laboperators
- Final Permission: 640
- Verified Result: 운영자 읽기 및 쓰기 가능

### LAB-INC-004: Restrictive ACL Mask

- Designed Cause: ACL Mask에 의해 지정된 읽기 권한 제한
- Diagnosis: getfacl
- Recovery: setfacl -m m::r--
- Verified Result: 개발자 읽기 허용 및 쓰기 제한

### LAB-INC-005: Parent Directory Access Restriction

- Designed Cause: 상위 디렉터리 통과 권한 부족
- Diagnosis: namei, stat, getfacl
- Recovery: 운영자 그룹에 디렉터리 통과 권한만 부여
- Verified Result: 운영자 파일 읽기 허용, 디렉터리 목록 조회 제한, 감사 담당자 접근 제한

### LAB-INC-006: Shared Group Mismatch

- Designed Cause: 공유 디렉터리 SetGID 미설정
- Diagnosis: stat, id
- Recovery: chmod 2770
- Verified Result: 신규 파일 소유 그룹 labshared 상속 확인

## 4. Recovery Verification

| Incident ID | Passed | Failed |
|---|---:|---:|
| LAB-INC-002 | 1 | 0 |
| LAB-INC-003 | 2 | 0 |
| LAB-INC-004 | 2 | 0 |
| LAB-INC-005 | 3 | 0 |
| LAB-INC-006 | 2 | 0 |
| Total | 10 | 0 |

## 5. Environment Integrity

| Verification Item | Actual Result |
|---|---|
| Original File Integrity | 4 files OK |
| SHA-256 Verification Exit Code | 0 |
| Original ACL Comparison Exit Code | 0 |
| Lab Files | 40 |
| Lab Directories | 20 |

## 6. Evidence

- [Incident Recovery Test](incident-recovery-test.txt)
- [Original ACL Configuration](acl-final.txt)
- [Source File Checksums](source-checksums.sha256)
- [Special Permissions Summary](special-permissions-summary.txt)

## 7. Preventive Measures

- Avoid broad permission changes such as chmod 777.
- Validate file ownership and user group membership.
- Inspect ACL masks and effective permissions.
- Check directory traversal permissions.
- Verify SetGID before creating shared files.
- Preserve original files and access control policies.

## 8. Limitations

- All incidents were designed in an isolated synthetic lab.
- The application is a shell script that prints a test message.
- Write permissions were verified using access checks rather than actual data modification.
- The submitted evidence confirms post-recovery conditions.
- Individual pre-recovery exit codes were not independently verified in the final submission.
- Production service availability and recovery time were not measured.

## 9. Conclusion

All ten post-recovery tests passed.

The original file contents and ACL configuration were preserved.

The lab demonstrates Linux access control configuration, permission troubleshooting, least-privilege recovery, and automated verification.

**Final Result: PASS — 10/10**
