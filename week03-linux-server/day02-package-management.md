# Week 03 - Day 02. Package Management

## 1. 학습 목표

- APT 및 dpkg 역할 이해
- Repository 및 Dependency 구조 이해
- 패키지 검색, 설치 및 상태 확인
- 설치 및 삭제 시뮬레이션 수행
- 패키지 관리 로그 분석
- jq 기반 JSON 데이터 처리

## 2. 실습 환경

- OS: Ubuntu 24.04 LTS
- Environment: WSL2
- Architecture: amd64
- APT: 2.8.4
- dpkg: 1.22.6

## 3. 패키지 관리 구조

| 구성 요소 | 역할 |
|---|---|
| Repository | 패키지 및 메타데이터 공급 |
| APT | 패키지 다운로드 및 의존성 해결 |
| dpkg | 로컬 패키지 설치 및 상태 관리 |
| Dependency | 프로그램 실행에 필요한 패키지 |

## 4. Repository 확인

```bash
ls -l /etc/apt/sources.list.d/
cat /etc/apt/sources.list.d/ubuntu.sources
sudo apt update
apt list --upgradable
```

확인 결과:

- noble
- noble-updates
- noble-security
- noble-backports

저장소 설정 및 서명 검증 키 정보를 확인하였다.
패키지 목록 갱신 후 업데이트 대상은 0개였다.
Repository 설정은 변경하지 않았다.

## 5. 기존 패키지 상태 조회

```bash
dpkg -l tree
apt policy tree
dpkg -L tree
command -v tree
```

| 항목 | 결과 |
|---|---|
| 설치 상태 | ii |
| 설치 버전과 후보 버전 | 일치 |
| 실행 파일 경로 | /usr/bin/tree |

## 6. jq 패키지 검색 및 의존성 확인

```bash
apt search '^jq$'
apt show jq
apt depends jq
apt policy jq
apt -s install jq
```

직접 의존성:

- libc6
- libjq1

설치 과정에서 추가된 간접 의존성:

- libonig5

설치 시뮬레이션 결과:

- 신규 설치: 3개
- 업데이트: 0개
- 삭제: 0개

## 7. jq 설치 및 검증

```bash
sudo apt install -y jq
jq --version
dpkg -l jq
command -v jq
```

| 검증 항목 | 결과 |
|---|---|
| 신규 설치 패키지 | jq, libjq1, libonig5 |
| 프로그램 버전 출력 | jq-1.7 |
| 패키지 버전 | 1.7.1-3ubuntu0.24.04.3 |
| 설치 상태 | ii |
| 실행 경로 | /usr/bin/jq |
| 시뮬레이션과 실제 설치 결과 | 일치 |

## 8. JSON 재고 데이터 처리

테스트 데이터는 기존 재고관리 실습의 가상 데이터를
JSON 형식으로 구성하였다.

```bash
jq '.' inventory.json
jq '.status' inventory.json
jq '.inventory | length' inventory.json
jq '[.inventory[].quantity] | add' inventory.json
jq '.inventory[] | select(.quantity >= 100)' inventory.json
```

| 검증 항목 | 결과 |
|---|---|
| JSON 데이터 조회 | PASS |
| 상태 필드 | running |
| 전체 품목 수 | 5 |
| 총 재고 수량 | 650 |
| 수량 100 이상 품목 | P001, P002, P003, P005 |

status 값은 테스트 JSON에 기록된 문자열이며
실제 서버 실행 상태를 검증한 결과는 아니다.

## 9. 패키지 삭제 시뮬레이션

```bash
apt -s remove jq
apt -s purge jq
apt -s autoremove
```

| 명령어 | 결과 |
|---|---|
| remove | jq 삭제 예정 |
| purge | jq 및 관련 설정 삭제 예정 |
| autoremove | 삭제 대상 0개 |

실제 삭제는 수행하지 않았다.
jq를 향후 Cloud 실습에 활용하기 위해 유지하였다.

jq가 설치된 상태이므로 관련 의존성은
현재 필요한 패키지로 유지된다.

## 10. 패키지 관리 로그 분석

```bash
sudo tail -n 30 /var/log/apt/history.log
sudo grep 'jq' /var/log/dpkg.log | tail -n 10
```

APT 설치 이력에서 jq와 의존성 설치를 확인하였다.

dpkg 상태 변화:

half-installed -> unpacked -> half-configured -> installed

최종 installed 상태 및 프로그램 실행을 확인하였다.

## 11. 독립 실습

### Q1. curl 패키지 버전 확인

```bash
apt policy curl
```

결과: 설치 버전과 후보 버전 일치

### Q2. 실행 파일 소속 패키지 확인

```bash
dpkg -S /usr/bin/curl
```

결과: curl 패키지 확인

### Q3. Nginx 의존성 조회

```bash
apt depends nginx
```

결과: nginx-common 및 주요 라이브러리 확인

### Q4. Nginx 설치 시뮬레이션

```bash
apt -s install nginx
```

결과:

- 신규 설치 대상: nginx, nginx-common
- 신규 설치: 2개
- 업데이트: 0개
- 삭제: 0개
- 실제 설치: 수행하지 않음

### Q5. JSON 조건 검색

```bash
jq '.inventory[] | select(.quantity >= 150)' inventory.json
```

결과:

- P002: 200
- P003: 150

### Q6. 패키지 관리 개념

정답: apt update 및 apt list --upgradable

개별 답변 미제출.
동일 명령어의 가이드 실습 수행은 확인됨.

## 12. 학습 결과

- 가이드 실습: 10/10 PASS
- 제출된 독립 실습: 5/5 PASS
- 패키지 설치 및 의존성 해결 확인
- 설치 시뮬레이션과 실제 결과 비교
- 패키지 상태 및 파일 소속 정보 조회
- JSON 데이터 필터링 및 집계
- APT 및 dpkg 로그 분석

Repository 설정 변경과 실제 패키지 삭제는 수행하지 않았다.

Day 02 Result: PASS

