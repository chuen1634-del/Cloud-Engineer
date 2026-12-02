# Day 04 - Reproducible Linux Log Analysis Lab

## Overview

This lab provides synthetic web server logs, configuration files, analysis results, and restoration scripts for Linux log analysis practice.

## Requirements

- Ubuntu 24.04 LTS
- Bash
- Git
- GNU Coreutils
- GNU Findutils
- grep
- awk
- sed
- tree (optional)

## Lab Contents

| Component | Description |
|---|---|
| sample-data/server | Completed synthetic lab snapshot |
| setup.sh | Restore the lab to a new directory |
| verify.sh | Validate files and stored analysis results |
| checksums.sha256 | SHA-256 baseline for sample files |

## Quick Start

From this directory, execute:

`bash setup.sh`

The default lab directory is:

`~/linux-labs/day04-log-analysis/server`

To verify the restored environment:

`bash verify.sh`

A custom target directory can also be provided as the first argument to both scripts.

The setup script refuses to overwrite an existing target directory.

## Expected Results

| Item | Result |
|---|---:|
| Lab Files | 24 |
| Report Files | 16 |
| Access Log Lines | 20 |
| Error Log Lines | 10 |
| Server Error Rate | 20.00% |
| Inventory API Error Rate | 75.00% |

## Incident Analysis

Detailed analysis is available in:

[sample-data/server/reports/incident-report.md](sample-data/server/reports/incident-report.md)

## Security

All included logs and configurations are synthetic training data.

The IP address range 192.0.2.0/24 is used for documentation examples.

No actual company logs, customer data, credentials, or production system configurations should be included.

## Limitations

The setup script restores a completed lab snapshot rather than re-executing every analysis command.

Original inode numbers, filesystem timestamps, and terminal execution history are not guaranteed to be reproduced.

The verification script checks file integrity and selected stored analysis results.

This lab does not deploy a live web server or database and does not simulate an actual service outage.

## Verification Evidence

- [Test Results](evidence/test-results.md)
- [Verification Output](evidence/verification-output.txt)

Test Status: PASS (5/5)

The lab was verified using files exported from the Git Index.

File integrity and overwrite protection were confirmed.
