# Week03 Day04 - Server Configuration

## 1. 학습 목표

- Linux 서버 설정 파일 구조 이해
- 설정 변경 전 백업 및 무결성 검증
- Systemd 서비스 설정 변경 및 적용
- EnvironmentFile을 활용한 환경 설정 분리
- 설정 오류에 대한 장애 분석 및 롤백

## 2. 실습 환경

- OS: Ubuntu / WSL2
- Service: inventory-lab.service
- Application: Python HTTP Server
- WorkingDirectory: /opt/inventory-lab
- Bind Address: 127.0.0.1
- Test Port: 8080, 9090
- Automatic Startup: disabled

## 3. 실습 수행 내용

### 3.1 기존 서버 환경 복원

- GitHub 저장소를 통해 개인 PC의 실습 자료 동기화
- 기존 실습용 사용자 및 그룹 확인
- Systemd 서비스 파일과 HTML 파일 배치
- 서비스 등록 및 실행
- TCP 8080 포트 및 HTTP 200 응답 확인

### 3.2 설정 파일 백업 및 무결성 검증

- cp -p를 사용한 원본 설정 백업
- diff -u를 사용한 원본과 백업 비교
- SHA256 해시값 일치 확인
- sha256sum -c를 사용한 백업 무결성 검증

### 3.3 서비스 설정 변경

ExecStart의 포트 번호를 8080에서 9090으로 변경하였다.

| 검증 항목 | 변경 전 | 파일 수정 직후 | 재시작 후 |
|---|---|---|---|
| 설정 포트 | 8080 | 9090 | 9090 |
| 실행 포트 | 8080 | 8080 | 9090 |
| HTTP 8080 | 200 | 200 | 연결 실패 |
| HTTP 9090 | 연결 실패 | 연결 실패 | 200 |

설정 파일의 상태(Configuration State)와 실제 실행 상태(Runtime State)가 다를 수 있음을 확인하였다.

### 3.4 환경 설정 외부화

EnvironmentFile을 사용하여 포트 및 Bind 주소를 서비스 정의 파일에서 분리하였다.

환경 설정:

- PORT=9090
- BIND_ADDRESS=127.0.0.1

서비스 정의:

- EnvironmentFile=/etc/systemd/system/inventory-lab.env
- ExecStart=/usr/bin/python3 -m http.server ${PORT} --bind ${BIND_ADDRESS}

환경 변수 기반 9090 포트 실행 및 HTTP 200 응답을 확인하였다.

환경 설정 파일의 내용만 변경하는 경우 daemon-reload 없이 restart를 통해 적용할 수 있다.

## 4. 장애 대응 실습

### SRV-INC-001: 잘못된 작업 디렉터리 설정

- 장애 재현: WorkingDirectory를 존재하지 않는 경로로 변경
- 증상: 서비스 실행 실패 및 HTTP 연결 실패
- 오류 코드: status=200/CHDIR
- 원인: 지정된 작업 디렉터리가 존재하지 않음
- 분석 도구: systemctl status, journalctl, ss, curl

### 복구 절차

1. 실패한 서비스 및 자동 재시작 중단
2. 백업 파일 무결성 검증
3. 기존 정상 설정 파일 복원
4. Systemd 서비스 정의 갱신
5. 서비스 시작
6. 설정 파일, 실행 포트 및 HTTP 응답 검증

### 복구 결과

- 원본 설정 비교: 차이 없음
- 서비스 상태: active
- 자동 시작 설정: disabled
- TCP 8080: LISTEN
- HTTP 응답: 200 OK
- 백업 파일 무결성: OK

## 5. 추가 학습 사항

### 서비스 실행 상태와 준비 상태의 차이

서비스가 active 상태임에도 포트 수신 대기 및 HTTP 요청이 실패하는 현상을 확인하였다.

Type=simple 서비스에서는 프로세스 실행 상태가 애플리케이션의 요청 처리 준비 완료를 보장하지 않는다.

초기화 지연이 원인일 가능성이 있으나 당시 정확한 원인은 확정하지 못하였다.

서비스 상태, TCP 포트, HTTP 응답을 각각 검증해야 한다.

### reset-failed

롤백 과정에서 Unit not loaded 메시지가 발생하였다.

이후 서비스 시작과 HTTP 응답은 정상적으로 확인하였다.

reset-failed는 실패 상태 또는 시작 제한 초기화가 필요한 경우에 사용하며 모든 복구 과정에서 필수적인 명령은 아니다.

## 6. 독립 실습 결과

| 항목 | 결과 |
|---|---|
| 백업 설정 확인 | PASS |
| 환경 변수 기반 설정 복원 | 부분 완료 |
| 환경 변수 기반 포트 변경 | PASS |
| 서비스 및 HTTP 응답 검증 | 부분 완료 |
| 서비스 상태 판단 | PASS |
| CHDIR 장애 원인 판단 | PASS |
| 원본 설정 롤백 | PASS |

독립 실습에서는 환경 변수 파일 복원 및 9090 HTTP 응답 검증 일부가 확인되지 않았다.

최종 원본 설정 복원 및 HTTP 200 응답은 확인하였다.

## 7. 핵심 학습 내용

- 설정 변경 전 반드시 백업 및 검증을 수행한다.
- 설정 파일 변경과 실제 서비스 반영은 별도의 과정이다.
- 설정 문법 검증이 서비스 실행 성공을 보장하지 않는다.
- 환경 설정 분리를 통해 서비스 정의의 변경을 최소화할 수 있다.
- 서비스 정상 여부는 프로세스, 포트, 애플리케이션 응답을 함께
