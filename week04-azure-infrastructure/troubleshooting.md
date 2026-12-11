# Azure Infrastructure Troubleshooting

## AZ-INC-001 - Azure CLI Authentication Blocked

### Environment

- Ubuntu / WSL2
- Azure CLI 2.94.1
- Personal Azure Subscription

### Symptom

Device Code 방식의 Azure CLI 로그인은 완료되었으나 Resource Group 조회 과정에서 인증 오류가 발생하였다.

### Error Message

AADSTS530035: Access has been blocked by security defaults.

### Diagnosis

- Azure CLI 패키지 설치 상태 정상
- Azure 계정 로그인 및 구독 선택 성공
- az account show 명령어 정상 실행
- az group list 명령어 실행 시 인증 요청 차단

Azure CLI 설치 오류나 Resource Group 구성 오류가 아닌 Entra ID 인증 정책 관련 문제로 판단하였다.

### Suspected Root Cause

Security Defaults에 따른 Device Code 인증 방식 제한으로 추정하였다.

세부 정책 차단 원인은 Entra ID 로그인 감사 로그를 통해 확인하지 않았으므로 확정하지 않았다.

### Resolution

1. az logout을 통해 기존 인증 세션 종료
2. az account clear를 통해 구독 캐시 초기화
3. WSL에서 Windows Explorer 실행 경로 확인
4. BROWSER 환경 변수 설정
5. az login을 통한 브라우저 기반 인증
6. 개인 Azure 구독 선택
7. Azure Resource Manager API 접근 재검증

### Verification

- Subscription State: Enabled
- Default Subscription: True
- Resource Group List: 정상 조회
- Exit Code: 0
- Security Defaults 변경 없음

### Status

Resolved

### Lessons Learned

- 인증 성공과 실제 Azure API 접근 성공은 별도로 검증해야 한다.
- RBAC 권한과 인증 보안 정책은 구분해야 한다.
- 인증 오류 해결을 위해 보안 정책을 임의로 비활성화하지 않는다.
- 지원되는 인증 방식으로 변경한 후 실제 API 요청을 검증한다.

## Additional Troubleshooting Records

| ID | 문제 | 대응 결과 |
|---|---|---|
| AZ-TS-001 | AADSTS16000 Tenant 접근 오류 | 이후 개인 기본 디렉터리 및 구독 접근 정상 확인 |
| AZ-TS-002 | 구독 목록 미표시 | 구독 필터 해제 후 기존 구독 확인 |
| AZ-TS-003 | 예산 통화 단위 불일치 | 월별 10,000 USD를 10 USD로 수정 |

AZ-TS-001의 정확한 해결 원인은 별도로 검증하지 않았다.

## Security Guidelines

- Device Code 공개 금지
- Access Token 공개 금지
- SSH Private Key 공개 금지
- Subscription ID 및 Tenant ID 마스킹
- Billing Account ID 마스킹
- 개인 이메일 및 실제 시스템 식별정보 마스킹
- Azure CLI 인증 정보 디렉터리 공개 금지
