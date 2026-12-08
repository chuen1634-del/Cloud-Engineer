# Week 03 - Day 01. Linux Server Architecture

## 1. 학습 목표

- Linux 서버의 전체 구성 요소 이해
- CPU, Memory, Disk 및 Load Average 확인
- Kernel, Process, Service의 차이 이해
- systemd 및 systemctl의 역할 이해
- 서비스 활성 상태와 자동 시작 설정 구분

## 2. 실습 환경

- OS: Ubuntu 24.04 LTS
- Architecture: x86_64
- Environment: WSL2
- Service Manager: systemd 255

## 3. Linux 서버 구조

| 구성 요소 | 역할 |
|---|---|
| Hardware | 연산 및 저장 자원 제공 |
| Kernel | 프로세스, 메모리, 파일 시스템, 네트워크 관리 |
| Operating System | 프로그램 실행 환경 제공 |
| systemd | 시스템 및 서비스 관리 |
| Application | 사용자에게 업무 기능 제공 |

## 4. 서버 리소스 점검

실행 명령어:

```bash
cat /etc/os-release
uname -r
uname -m
nproc
free -h
df -h /
uptime
```

검증 결과:

| 항목 | 결과 |
|---|---|
| 운영체제 및 Kernel 확인 | PASS |
| CPU Architecture 확인 | PASS |
| CPU 자원 확인 | PASS |
| Memory 여유 공간 확인 | PASS |
| Disk 여유 공간 확인 | PASS |
| Load Average 확인 | PASS |

측정 시점에서 리소스 부족 징후는 발견되지 않았다.
Load Average는 CPU 사용률과 다른 지표임을 확인하였다.

## 5. systemd 및 서비스 상태 확인

실행 명령어:

```bash
ps -p 1 -o pid,comm,args
systemctl --version
systemctl is-system-running
systemctl list-units --type=service --state=running --no-pager
systemctl list-units --type=service --state=failed --no-pager
```

검증 결과:

| 항목 | 결과 |
|---|---|
| PID 1 | systemd |
| System Status | running |
| Running Services | 13 |
| Failed Services | 0 |

## 6. 서비스 개별 상태 확인

| Service | Active State | Unit File State |
|---|---|---|
| systemd-resolved | active | enabled |
| cron | active | enabled |
| systemd-journald | active | 미확인 |

Active는 현재 서비스 활성 상태를 의미한다.
Enabled는 서비스 자동 시작 관련 설정 상태를 의미한다.

두 상태는 독립적으로 관리된다.

## 7. 독립 실습

### Q1. 실패한 서비스 조회

```bash
systemctl list-units --type=service --state=failed --no-pager
```

결과: 실패 서비스 0개

### Q2. cron 서비스 상태 조회

```bash
systemctl status cron --no-pager
```

결과: active (running)

### Q3. 로그 서비스 활성 상태 조회

```bash
systemctl is-active systemd-journald
```

결과: active

### Q4. DNS 서비스 프로세스 조회

```bash
pgrep -af "systemd-resolved"
```

결과: 대상 프로세스 확인

### Q5. 서비스 상태 해석

조건: inactive / enabled

답변: 자동 시작 설정은 존재하지만 현재 서비스는
활성화되어 있지 않은 상태이다.

독립 실습 결과: 5/5 PASS

## 8. 로그 관찰 사항

### OBS-001. DNS Cache Flush

- 대상: systemd-resolved
- 메시지: Clock change detected. Flushing caches.
- 현재 서비스 상태: active
- 판단: 시간 변경에 따른 DNS 캐시 초기화 관찰
- 정확한 발생 원인: 미확인
- 설정 변경: 없음

### OBS-002. Unset Environment Variable

- 대상: cron
- 메시지: EXTRA_OPTS 환경변수 미설정
- 현재 서비스 상태: active
- 예약 작업 실행 기록: 확인
- 판단: 서비스 실행 실패는 확인되지 않음
- 설정 변경: 없음

## 9. 학습 결과

- Linux 서버의 구성 요소 및 역할 이해
- 서버 리소스 조회 및 기본 상태 해석
- systemd 기반 서비스 상태 조회
- Active 및 Enabled 상태 구분
- 실제 프로세스와 서비스 상태 확인
- 로그 메시지와 실제 서비스 장애 구분

이번 실습은 읽기 전용 상태 점검으로 수행하였으며,
기존 시스템 서비스의 설정을 변경하지 않았다.

공개 저장소에는 호스트명, 실제 사용자 정보,
내부 IP, PID 및 원본 리소스 측정값을 기록하지 않는다.

Day 01 Result: PASS
