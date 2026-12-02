# Cloud Engineer Journey

## Project Overview
Cloud / Infrastructure Engineer 직무 전환을 목표로 진행하는 8주간의 실습 프로젝트입니다.

이론 학습과 함께 실제 인프라 구축, 운영, 장애 대응 경험을 쌓고 실습 결과를 Git으로 관리합니다.

## Learning Objectives

- Linux 시스템 운영 및 관리
- Network 기본 원리 및 통신 구조 이해
- Cloud Infrastructure 구축
- 서버 및 서비스 운영
- Troubleshooting 및 Monitoring
- Git 기반 기술 문서 관리

## Learning Roadmap

| Week | Topic | Status |
|---|---|---|
| 01 | Linux Fundamentals | In Progress |
| 02 | Network Fundamentals | Pending |
| 03 | Linux Server | Pending |
| 04 | Azure Infrastructure | Pending |
| 05 | Web Server | Pending |
| 06 | Troubleshooting | Pending |
| 07 | Monitoring | Pending |
| 08 | Final Project | Pending |

## Lab Environment

- Host OS: Windows
- Linux: Ubuntu 24.04 LTS
- Virtualization: WSL2
- Version Control: Git

## Documentation Policy

- 실제 수행한 실습 결과를 기록한다.
- 명령어의 목적과 실행 결과를 기록한다.
- 오류 발생 시 원인과 해결 과정을 문서화한다.
- 개인정보 및 회사 시스템 식별 정보는 공개하지 않는다.

## Week 01 - Linux Fundamentals

| Day | Topic | Status |
|---|---|---|
| Day 01 | WSL2 and Ubuntu Setup | Completed |
| Day 02 | Linux Filesystem | Completed |
| Day 03 | File Operations and Rollback | Completed |
| Day 04 | Linux Log Analysis | Technical Lab Completed |
| Day 05 | Users and Permissions | Planned |
| Day 06 | Linux Integrated Lab | Planned |
| Day 07 | Weekly Review | Planned |

### Lab Documentation

- [Day 04 - Linux Log Analysis](week01-linux/day04-log-analysis.md)
- [Incident Analysis Report](week01-linux/labs/day04/sample-data/server/reports/incident-report.md)
- [Reproducible Day 04 Lab](week01-linux/labs/day04/README.md)
- [Linux Command Reference](week01-linux/linux-commands.md)
- [Troubleshooting Records](week01-linux/troubleshooting.md)

### Reproducible Lab Environment

Day 04 includes synthetic lab data, a restoration script, and an integrity verification script.

After cloning this repository on a new Ubuntu environment:

`cd week01-linux/labs/day04`

`bash setup.sh`

`bash verify.sh`

The default restored directory is:

`~/linux-labs/day04-log-analysis/server`

Existing lab directories are not overwritten.

### Portfolio Scope

This repository records hands-on infrastructure engineering training, including Linux administration, log analysis, configuration management, troubleshooting, and reproducible lab environments.

All simulated incidents and synthetic data are distinguished from actual production operations.
