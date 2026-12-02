# Incident Analysis Report

## 1. Incident Information

| Item | Description |
|---|---|
| Incident ID | LAB-INC-001 |
| Environment | WSL2 / Ubuntu 24.04 LTS |
| Service | Simulated Inventory Web Service |
| Incident Date | 2026-11-30 (Synthetic Log Date) |
| Analysis Date | 2026-12-01 |
| Category | HTTP 5xx / Database Connectivity |
| Status | Analysis Completed |
| Root Cause | Not Confirmed |

## 2. Incident Summary

가상의 재고관리 웹 서비스에서 HTTP 500 및 HTTP 503 오류와 응답 지연이 발생하였다.

Access Log와 Error Log를 기반으로 오류 발생 범위, 응답 시간, 장애 발생 시점 및 원인 후보를 분석하였다.

## 3. Service Metrics

| Metric | Result |
|---|---:|
| Total Requests | 20 |
| Successful Requests (2xx) | 13 |
| Client Errors (4xx) | 3 |
| Server Errors (5xx) | 4 |
| Success Rate | 65.00% |
| Server Error Rate | 20.00% |
| Average Latency | 295.50 ms |
| 2xx Average Latency | 138.08 ms |
| 5xx Average Latency | 1012.50 ms |

서버 오류 응답의 평균 응답 시간은 성공 응답 대비 약 7.3배 길게 나타났다.

## 4. Impact Analysis

| Endpoint | Requests | Server Errors | Error Rate |
|---|---:|---:|---:|
| /api/inventory | 4 | 3 | 75.00% |
| /api/orders | 2 | 1 | 50.00% |
| Other Endpoints | 14 | 0 | 0.00% |

전체 서버 오류 4건 중 3건이 재고관리 API에서 발생하였으므로 해당 API를 우선 조사 대상으로 선정하였다.

## 5. Incident Timeline

| Time | HTTP Status | Event |
|---|---|---|
| 09:02:12 | 500 | Database connection timeout |
| 09:02:18 | 500 | Database connection timeout |
| 09:04:05 | 503 | Upstream service unavailable |
| 09:06:03 | 200 | Database connection restored |

Observed Interval: 3 minutes 51 seconds.

최초 오류 기록부터 정상 응답 기록까지의 관측 시간이며 실제 장애 지속 시간이나 MTTR로 확정하지 않는다.

별도로 09:07:02 주문 처리 API에서 HTTP 500이 발생하였으며, 09:07:10 HTTP 201 응답이 확인되었다. 재고관리 API 장애와 동일한 원인인지는 확인되지 않았다.

## 6. Root Cause Analysis

### Confirmed Findings

- HTTP 500 오류와 Database connection timeout 메시지가 동일 시각에 기록되었다.
- HTTP 503 오류와 Upstream service unavailable 메시지가 동일 시각에 기록되었다.
- 재고관리 API에서 서버 오류가 집중적으로 발생하였다.
- 09:06:03 DB 연결 복구 메시지와 HTTP 200 응답이 확인되었다.
- 500ms 이상 소요된 요청 4건은 모두 HTTP 5xx 응답이었다.

### Suspected Causes

- Database connectivity issue.
- Database response delay.
- Upstream service availability issue.

### Unverified Items

- Database server health.
- Network connectivity.
- Connection pool utilization.
- Application resource utilization.
- Actual service downtime.

가상의 로그 분석 결과만으로 근본 원인을 확정할 수 없으므로 Root Cause는 미확인 상태로 관리한다.

## 7. Recommended Actions

| Priority | Action |
|---|---|
| P1 | 애플리케이션 및 데이터베이스 서비스 상태 확인 |
| P1 | 애플리케이션과 데이터베이스 간 연결 상태 점검 |
| P1 | 데이터베이스 및 Upstream 서비스 로그 분석 |
| P2 | CPU, Memory, Disk 및 Connection Pool 사용량 확인 |
| P2 | Timeout 및 연결 수 설정의 적정성 검토 |
| P2 | 실제 원인에 기반한 복구 조치 및 정상 응답 검증 |
| P3 | 오류율 및 응답 시간 모니터링 체계 검토 |

위 조치는 실제 운영 환경에서 수행할 후속 대응 방안이며 이번 실습에서 직접 실행한 조치는 아니다.

## 8. Analysis Evidence

| File | Description |
|---|---|
| analysis-summary.txt | 전체 서비스 운영 지표 |
| http-status-summary.txt | HTTP 상태 코드별 집계 |
| api-error-rate.txt | API별 서버 오류율 |
| incident-timeline.txt | 장애 관련 로그 타임라인 |
| slow-requests.log | 응답 지연 요청 기록 |
| database-unique-errors.txt | 중복 제거된 DB 오류 기록 |
| access-masked.log | IP 마스킹 적용 로그 |
| source-checksums.sha256 | 원본 로그 무결성 검증 기준 |

## 9. Preventive Measures

- API별 HTTP 5xx 오류율 모니터링.
- 응답 시간 증가 여부 지속 확인.
- Database 및 Upstream 서비스 상태 모니터링.
- 로그 보존 및 로테이션 관리.
- Request ID 또는 Trace ID 기반 로그 추적.
- 변경 전 백업 및 변경 후 검증.
- 공개용 로그 데이터의 민감 정보 검토.

## 10. Scope and Limitations

- 실제 운영 서버가 아닌 가상 로그 데이터를 기반으로 수행하였다.
- 실제 서비스 중단 및 복구 작업은 수행하지 않았다.
- 로그 간 시간적 일치만으로 장애 원인을 확정하지 않았다.
- 설정 파일 변경 실습은 장애 복구 조치와 별개로 수행하였다.
- 분석 대상은 소규모 샘플 데이터이며 실제 서비스 SLA를 평가하지 않는다.

## 11. Conclusion

Linux 명령어를 활용하여 웹 서비스의 오류 현황, API별 영향 범위, 응답 지연 및 장애 타임라인을 분석하였다.

재고관리 API를 우선 조사 대상으로 선정하고 데이터베이스 연결 문제를 주요 원인 후보로 도출하였다.

분석 결과와 확인되지 않은 사항을 구분하여 후속 장애 대응 방안을 수립하였다.

**Lab Status: Analysis Completed**

**Root Cause Status: Unconfirmed**
