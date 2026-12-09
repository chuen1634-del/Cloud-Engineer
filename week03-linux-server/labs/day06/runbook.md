# Inventory Server Operations Runbook

## 1. 운영 대상

- Service: inventory-lab.service
- URL: http://127.0.0.1:8080
- Application Directory: /opt/inventory-lab
- Application Files: index.html, inventory.json
- Service User: labops
- Service Group: laboperators

## 2. 실행 전제 조건

- Systemd 기반 Ubuntu 환경
- Python3, Bash, curl, iproute2 및 sudo 사용 가능
- 기존 실습용 서비스 및 사용자 계정 구성 완료
- Day02 재고 데이터 파일이 Git 저장소에 존재
- 지정된 실습용 서버 및 파일에 대한 작업 권한 확보

본 운영 절차서는 기존 Week03 실습 환경을 기준으로 한다.

## 3. 일상 운영 점검

Git 저장소 루트에서 실행한다.

```bash
cd ~/cloud-engineer-journey

sudo -v

bash week03-linux-server/labs/day06/scripts/health-check.sh

echo "Exit Code: $?"
```

정상 기준:

- PASS: 9
- FAIL: 0
- RESULT: HEALTHY
- Exit Code: 0

## 4. 서비스 상태 확인

```bash
systemctl is-active inventory-lab.service

systemctl status inventory-lab.service --no-pager -l

ss -tln '( sport = :8080 )'
```

## 5. HTTP 응답 확인

```bash
curl -I --max-time 3 http://127.0.0.1:8080/

curl -I --max-time 3 http://127.0.0.1:8080/inventory.json
```

## 6. 장애 유형별 대응

### Case 1. JSON HTTP 404

1. 서비스 실행 상태 확인
2. HTML HTTP 응답 확인
3. JSON 파일 존재 여부 확인
4. 파일 권한 및 소유권 확인
5. 서비스 계정 읽기 권한 확인

```bash
ls -l /opt/inventory-lab/

stat -c '%n %a %U:%G' /opt/inventory-lab/inventory.json

sudo -u labops test -r /opt/inventory-lab/inventory.json

echo "Exit Code: $?"
```

파일이 누락된 경우 검증된 원본 또는 백업 파일을 사용하여 복원한다.

파일 권한 오류인 경우 기존 정상 권한을 확인한 후 복원한다.

```bash
sudo chmod 644 /opt/inventory-lab/inventory.json
```

### Case 2. Connection Refused

1. 서비스 실행 상태 확인
2. TCP 8080 LISTEN 여부 확인
3. 서비스 로그 확인
4. 서비스 중단이 원인인 경우 시작

```bash
systemctl status inventory-lab.service --no-pager -l

sudo journalctl -u inventory-lab.service -n 20 --no-pager
```

서비스가 중지된 상태임을 확인한 경우 실행한다.

```bash
sudo systemctl start inventory-lab.service

curl -I --retry 3 --retry-connrefused --retry-delay 1 --max-time 3 http://127.0.0.1:8080/
```

지속적으로 접속이 실패하는 경우 서비스 설정 및 로그를 추가 분석한다.

### Case 3. JSON 문법 또는 무결성 검증 실패

```bash
python3 -m json.tool /opt/inventory-lab/inventory.json

sha256sum ~/cloud-engineer-journey/week03-linux-server/labs/day02/inventory.json /opt/inventory-lab/inventory.json
```

파일 읽기 권한과 존재 여부를 먼저 확인한다.

내용 불일치가 확인되면 변경 이력을 검토하고 복구가 필요한 경우 검증된 원본을 사용한다.

## 7. 로그 조회

```bash
sudo journalctl -u inventory-lab.service -n 20 -o cat --no-pager

sudo journalctl -u inventory-lab.service --since "10 minutes ago" --no-pager
```

## 8. 장애 복구 후 검증

1. Health Check Script 재실행
2. 전체 9개 항목 PASS 확인
3. Exit Code 0 확인
4. 기존 Baseline 보고서와 비교
5. 장애 원인 및 복구 조치 기록

## 9. 운영 시 주의사항

- 장애 원인을 확인하기 전에 무조건 재시작하거나 파일을 삭제하지 않는다.
- 불필요한 관리자 권한 사용을 최소화한다.
- 파일 권한을 임의로 777로 변경하지 않는다.
- 복구 전 정상 백업의 무결성을 확인한다.
- 서비스 active 상태만으로 정상 여부를 판단하지 않는다.
- 공개 저장소에 원본 시스템 로그와 식별정보를 등록하지 않는다.

## 10. 적용 범위

본 Runbook은 로컬 재고관리 테스트 서버의 운영 절차를 정의한다.

실제 운영 환경에 적용하려면 보안 정책, 서비스 구성, 변경 승인 절차 및 데이터 검증 기준에 맞게 수정해야 한다.
