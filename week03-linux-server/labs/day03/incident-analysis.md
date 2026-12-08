# SRV-INC-001 - Service Execution Failure

## 1. 장애 개요

- 대상: inventory-lab.service
- 유형: Service Execution Failure
- 환경: Ubuntu 24.04 LTS / WSL2
- 재현 방식: 의도적인 Unit 파일 변경

## 2. 장애 증상

- Service State: failed
- Exit Status: 203/EXEC
- TCP 8080 Listener: 없음
- HTTP Connection: 실패

## 3. 원인 분석

```bash
systemctl status inventory-lab --no-pager
sudo journalctl -u inventory-lab -n 20 --no-pager
systemctl cat inventory-lab
ls -l /usr/bin/python3-invalid
```

주요 오류:

```text
status=203/EXEC
Failed with result 'exit-code'.
```

Root Cause:

ExecStart에 존재하지 않는 실행 파일 경로를 지정하였다.

정상 경로: /usr/bin/python3
장애 경로: /usr/bin/python3-invalid

장애 재현 중 반복적인 자동 재시작을 방지하기 위해
Restart=no를 임시 적용하였다.

## 4. 복구 절차

1. 정상 Unit 백업 파일 복원
2. SHA-256 값 비교
3. systemd-analyze verify 수행
4. daemon-reload 수행
5. reset-failed 수행
6. 서비스 시작
7. 서비스 및 HTTP 정상화 검증

## 5. 복구 결과

| 검증 항목 | 결과 |
|---|---|
| 백업 및 복구 파일 SHA-256 | 일치 |
| Service State | active |
| TCP Listener | 정상 |
| HTTP Response | 200 OK |
| Inventory Record Count | 5 |
| Inventory Total Quantity | 650 |
| Restart Policy | on-failure |

Recovery Result: PASS

## 6. 재발 방지 방안

- Unit 파일 변경 전 정상 설정 백업
- 실행 파일 존재 여부 확인
- systemd-analyze verify를 통한 사전 검사
- daemon-reload 이후 서비스 재시작
- 실제 HTTP 및 데이터 응답 검증

## 7. 학습 교훈

서비스 시작 명령어의 성공 여부만으로
애플리케이션의 정상 실행을 판단할 수 없다.

Service State, Process, Port, HTTP Response,
Application Data를 단계적으로 확인해야 한다.
