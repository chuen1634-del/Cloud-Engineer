# Server Operations Incident Report

## 1. 실습 개요

재고관리 테스트 서버를 대상으로 파일 누락, 파일 권한 오류 및 서비스 중단 장애를 재현하였다.

동일한 Health Check Script를 사용하여 정상 상태, 장애 상태 및 복구 상태를 검증하였다.

## 2. SRV-INC-002 - Missing Inventory File

### 장애 원인

inventory.json 파일을 웹 서버의 작업 디렉터리 외부로 이동하여 데이터 파일 누락 상황을 재현하였다.

### 주요 증상

- 서비스 active
- TCP 8080 LISTEN
- HTML HTTP 200
- JSON HTTP 404
- Health Check 4 PASS / 5 FAIL
- Exit Code 1

### 원인 분석

systemctl, ss, curl, ls 및 journalctl을 활용하였다.

서비스와 네트워크는 정상이나 요청한 데이터 파일이 존재하지 않는 것을 확인하였다.

### 복구 조치

- 백업 파일 SHA256 무결성 검증
- install 명령어를 이용한 데이터 파일 복원
- 소유자, 그룹 및 권한 644 적용

### 복구 결과

- Health Check 9/9 PASS
- Exit Code 0
- Baseline 보고서와 차이 없음

### 재발 방지

- 배포 전 데이터 파일 존재 여부 확인
- 검증된 백업 파일 유지
- 배포 후 HTTP 응답 및 파일 무결성 확인

## 3. SRV-INC-003 - File Permission Error

### 장애 원인

inventory.json 파일의 권한을 644에서 000으로 변경하였다.

### 주요 증상

- 서비스 active
- TCP 8080 LISTEN
- HTML HTTP 200
- JSON HTTP 404
- 서비스 계정 파일 읽기 검사 Exit Code 1
- Health Check 4 PASS / 5 FAIL

### 원인 분석

파일은 존재하지만 서비스 실행 계정에 읽기 권한이 없는 것을 확인하였다.

현재 Python HTTP Server에서는 파일 접근 실패 시 HTTP 404가 반환되었다.

### 복구 조치

- chmod 644를 통한 정상 권한 복원
- stat을 통한 소유권 및 권한 확인
- 서비스 실행 계정의 파일 읽기 권한 검증

### 복구 결과

- Health Check 9/9 PASS
- Exit Code 0
- Baseline 보고서와 차이 없음

### 재발 방지

- 배포 시 적절한 소유자 및 그룹 설정
- 최소 권한 원칙 적용
- 서비스 실행 계정 기준 접근 권한 검증

## 4. SRV-INC-004 - Service Stopped

### 장애 원인

systemctl stop 명령어로 테스트 서비스를 수동 중지하였다.

### 주요 증상

- 서비스 inactive
- TCP 8080 LISTEN 없음
- curl Connection Refused
- 로컬 데이터 파일 및 권한 정상
- Health Check 4 PASS / 5 FAIL
- Exit Code 1

### 원인 분석

서비스 실행 상태, TCP 수신 대기 및 로컬 파일 상태를 비교하였다.

데이터 파일이 아닌 서비스 중단으로 인한 연결 실패임을 확인하였다.

### 복구 조치

- systemctl start 명령어로 서비스 시작
- curl 재시도 옵션을 적용한 HTTP 응답 확인
- Health Check 재실행

### 추가 관측 사항

서비스 시작 직후 첫 HTTP 연결에서 Connection Refused가 발생하였다.

1초 후 재시도에서 HTTP 200 응답을 확인하였다.

서비스 실행과 애플리케이션 준비 완료가 서로 다른 시점에 발생할 수 있음을 확인하였다.

### 복구 결과

- Health Check 9/9 PASS
- Exit Code 0
- Baseline 보고서와 차이 없음
- 자동 시작 설정 disabled 유지

### 재발 방지 및 운영 대책

- 서비스 상태 및 포트 점검
- 제한된 재시도를 활용한 준비 상태 확인
- 지속적인 실패 발생 시 서비스 로그 분석

## 5. 종합 결과

| Incident | Detection | Recovery | Baseline Comparison |
|---|---|---|---|
| SRV-INC-002 | PASS | PASS | Identical |
| SRV-INC-003 | PASS | PASS | Identical |
| SRV-INC-004 | PASS | PASS | Identical |

## 6. Lessons Learned

- 장애 증상과 근본 원인을 구분해야 한다.
- 동일한 Health Check 실패 패턴도 서로 다른 원인을 가
