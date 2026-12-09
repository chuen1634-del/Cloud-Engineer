# Week03 Day05 - Server Logging

## 1. 학습 목표

- Systemd Journald 로그 수집 구조 이해
- Journalctl을 활용한 서비스 로그 조회
- 실시간 로그 모니터링
- 시간, 중요도 및 키워드 기반 로그 필터링
- HTTP 요청 로그 분석 및 통계 생성
- 로그 기반 장애 원인 분석

## 2. 실습 환경

- OS: Ubuntu / WSL2
- Service: inventory-lab.service
- Application: Python HTTP Server
- Logging: Systemd Journald
- Bind Address: 127.0.0.1
- Port: 8080

## 3. 실습 수행 내용

### 3.1 로그 수집 환경 확인

- systemd-journald 실행 상태 확인
- 재고관리 서버 실행 상태 확인
- Journal 저장 디렉터리 확인
- Journal 디스크 사용량 조회
- TCP 8080 LISTEN 및 HTTP 200 응답 확인

### 3.2 Journalctl 기본 조회

- 특정 서비스 로그 조회
- 최근 로그 조회
- 현재 부팅 세션 로그 조회
- 특정 시간 범위 로그 조회
- Error 이상 중요도 로그 조회
- 메시지 중심 출력

### 3.3 HTTP 요청 로그 생성

정상 페이지 및 존재하지 않는 페이지에 HTTP 요청을 발생시켰다.

- 정상 요청: HTTP 200
- 존재하지 않는 파일 요청: HTTP 404

HTTP 상태 코드와 Journal Priority는 서로 다른 기준임을 학습하였다.

### 3.4 실시간 로그 모니터링

journalctl의 Follow 기능을 활용하여 실시간으로 HTTP 요청 로그를 확인하였다.

별도의 Terminal에서 HTTP 요청을 발생시키고 200 및 404 응답 로그를 모니터링하였다.

### 3.5 로그 추출 및 필터링

- 현재 부팅 세션의 서비스 로그 추출
- 특정 장애 발생 시간 범위 조회
- CHDIR, failed, restart counter 키워드 검색
- Error 이상 중요도 로그 분리
- HTTP 요청 로그 분리

### 3.6 로그 통계 분석

grep, awk, sort, uniq 명령어를 활용하여 상태 코드, HTTP Method 및 요청 경로별 통계를 생성하였다.

## 4. 실제 로그 분석 결과

### 4.1 전체 로그 현황

| 항목 | 결과 |
|---|---:|
| 전체 Journal 로그 | 89행 |
| HTTP 요청 로그 | 13건 |
| Error 이상 로그 | 9행 |
| CHDIR 실행 실패 | 9회 |
| 자동 재시작 예약 | 8회 |

### 4.2 HTTP 상태 코드별 통계

| HTTP Status | Count | Ratio |
|---|---:|---:|
| 200 | 11 | 84.6% |
| 404 | 2 | 15.4% |
| Total | 13 | 100% |

### 4.3 HTTP Method별 통계

| Method | Count |
|---|---:|
| GET | 1 |
| HEAD | 12 |
| Total | 13 |

### 4.4 요청 경로별 통계

| Path | Count |
|---|---:|
| / | 11 |
| /not-found-day05.html | 1 |
| /day05-live-test.html | 1 |

상태 코드, Method, 요청 경로별 집계가 모두 13건으로 일치하였다.

해당 통계는 Day04~05 실습 과정에서 수집한 로그 스냅샷을 기반으로 하며 의도적인 오류 요청이 포함되어 있다. 실제 운영 환경의 가용성 또는 서비스 오류율을 의미하지 않는다.

## 5. 장애 대응 분석

Day04에서 발생한 SRV-INC-001 장애를 기존 Journal 로그를 활용하여 재분석하였다.

- Root Cause: 존재하지 않는 WorkingDirectory 설정
- Error Code: 200/CHDIR
- 최초 실행 실패: 1회
- 자동 재시작: 8회
- 전체 실행 실패: 9회
- 복구 방법: 정상 설정 백업본 복원
- 복구 결과: TCP 8080 LISTEN 및 HTTP 200 OK

상세 내용은 labs/day05/incident-report.md에 정리하였다.

## 6. 독립 실습

- 최근 서비스 로그 조회: 성공
- Error 이상 중요도 로그 조회: 성공
- HTTP 404 요청 횟수 집계: 검색 패턴 수정 필요
- HTTP 200 응답 비율 계산: 84.6%
- HTTP 404 원인 판단: 정답
- 자동 재시작 장애 원인 판단: 정답
- HTTP 상태 코드와 Journal Priority 구분: 정답

최초 검증 결과는 7개 항목 중 6개 성공이다.

## 7. 핵심 학습 내용

- 서버 장애 분석 시 특정 서비스의 로그를 우선 확인한다.
- 장애 발생 시간 범위를 제한하여 로그를 분석한다.
- HTTP 상태 코드와 Journal Priority는 별개이다.
- 하나의 장애가 여러 로그 메시지를 생성할 수 있다.
- 자동 재시작은 잘못된 설정 자체를 해결하지 않는다.
- 서비스 실행 상태, 포트 수신 대기, HTTP 응답을 함께 확인한다.
- 원본 로그와 집계 보고서를 분리하여 관리한다.

## 8. 보안 관리

- 원본 시스템 로그는 로컬 환경에 보관한다.
- 공개 저장소에는 식별정보를 제외한 통계 및 분석 결과만 등록한다.
- 기존 시스템의 로그 저장 정책 및 설정은 변경하지 않았다.
