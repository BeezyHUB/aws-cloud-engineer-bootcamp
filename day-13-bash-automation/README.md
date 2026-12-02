# Day 13 — Bash Scripting & Automation

## Project Overview

Developed an automated Linux system health monitoring solution using Bash scripting to collect system metrics, evaluate resource utilization, generate persistent logs, and execute scheduled health checks using Cron.

This project demonstrates practical automation skills applicable to Cloud Engineering, DevOps, infrastructure monitoring, and Linux system administration.

## Technologies Used

- Bash Scripting
- Ubuntu / WSL2
- Linux CLI
- Cron Scheduler
- AWK
- SED
- Linux Filesystem Management
- GitHub

## Project Objectives

- Automate repetitive system administration tasks.
- Collect and evaluate system resource metrics.
- Implement conditional warning and critical thresholds.
- Develop reusable monitoring functions.
- Generate persistent daily log files.
- Schedule automated monitoring tasks.
- Validate automation through practical testing.

## Automation Architecture

Cron Scheduler → Logging Script → Health Monitoring Script → Resource Collection → Threshold Evaluation → Daily Log File

The monitoring solution separates system diagnostics from execution and logging responsibilities to improve maintainability and code reusability.

## Scripts Developed

| Script | Functionality |
|---|---|
| system-check.sh | Basic automated system diagnostics |
| variables.sh | Variable assignment and command substitution |
| user-input.sh | Interactive configuration |
| disk-monitor.sh | Disk utilization monitoring |
| disk-monitor-test.sh | Simulated threshold testing |
| filesystem-check.sh | Multiple filesystem monitoring |
| memory-monitor.sh | Repeated memory monitoring |
| functions.sh | Modular system diagnostics |
| health-monitor.sh | Consolidated system health monitoring |
| run-monitor.sh | Automated execution and persistent logging |

## Phase 1 — System Diagnostics

Created a Bash script to automate system diagnostic commands, including system uptime, memory availability, disk utilization, and timestamps.

![System Check](bash-system-check-success.png)

## Phase 2 — Conditional Monitoring

Implemented conditional logic to classify resource utilization into three operational states.

| Utilization | Status |
|---|---|
| Below 80% | HEALTHY |
| 80–89% | WARNING |
| 90% or higher | CRITICAL |

### Scenario Testing

| Simulated Usage | Expected Status | Actual Status | Result |
|---|---|---|---|
| 50% | HEALTHY | HEALTHY | PASS |
| 85% | WARNING | WARNING | PASS |
| 95% | CRITICAL | CRITICAL | PASS |

Successfully validated all three conditional branches without consuming additional disk resources.

![Conditional Testing](bash-conditional-testing.png)

## Phase 3 — Loop-Based Automation

Implemented for loops to monitor multiple filesystem paths and while loops to perform repeated memory checks.

### Filesystem Monitoring Results

| Filesystem Path | Utilization | Status |
|---|---|---|
| Linux Root / | 1% | HEALTHY |
| Windows /mnt/c | 60% | HEALTHY |
| Temporary Storage /tmp | 0% | HEALTHY |

![Filesystem Monitoring](bash-filesystem-monitoring.png)

### Repeated Memory Monitoring

Executed five automated memory checks at five-second intervals.

| Check | Memory Used |
|---|---|
| 1 | 544 MiB |
| 2 | 542 MiB |
| 3 | 543 MiB |
| 4 | 545 MiB |
| 5 | 546 MiB |

- Monitoring duration: 20 seconds between first and final samples.
- Available memory: approximately 7.1 GiB.
- Swap utilization: 0%.
- Successful checks: 5/5.

![Memory Monitoring](bash-memory-monitoring.png)

## Phase 4 — Modular Health Monitoring

Developed reusable Bash functions to separate monitoring responsibilities.

| Function | Responsibility |
|---|---|
| check_cpu | System load and uptime reporting |
| check_memory | Memory utilization monitoring |
| check_disk | Filesystem utilization monitoring |
| evaluate_usage | Conditional threshold evaluation |

Applied the DRY (Don't Repeat Yourself) principle by reusing threshold evaluation logic across memory and disk monitoring.

Validated Bash syntax using `bash -n` before execution.

### Automated Health Monitor Results

| Resource | Observed Result | Status |
|---|---|---|
| Memory | 7% | HEALTHY |
| Linux Root Filesystem | 1% | HEALTHY |
| Windows C: Drive | 60% | HEALTHY |
| Temporary Storage | 0% | HEALTHY |
| Swap | 0% | Unused |

All four threshold-based resource checks returned healthy results.

![Automated Health Monitor](bash-health-monitor-success.png)

## Phase 5 — Persistent Logging

Implemented automated daily log generation using:

- Timestamp-based filenames.
- Automatic log directory creation.
- Standard output and error capture.
- Append-based logging using `tee -a`.
- Historical report verification using `grep`.

Verified that multiple monitoring reports were retained without overwriting previous results.

![Persistent Logging](bash-persistent-logging.png)

## Phase 6 — Scheduled Automation

Configured Cron to execute the monitoring solution every minute during a controlled testing period.

**Cron expression:** `* * * * *`

### Scheduling Results

| Metric | Result |
|---|---|
| Initial Report Count | 3 |
| Final Verified Report Count | 55 |
| Additional Reports Recorded | 52 |
| Scheduling Interval | 1 minute |
| Cron Service | Active |

Successfully resolved a Cron syntax error, installed the corrected schedule, and verified an increase in stored monitoring reports.

Removed the temporary scheduled task after testing to prevent unnecessary log accumulation.

![Cron Automation](bash-cron-automation-success.png)

## How to Run the Project

Clone the repository and navigate to the Day 13 project directory.

Run the consolidated monitoring script:

```bash
bash health-monitor.sh
```

Run the monitoring script with persistent logging:

```bash
bash run-monitor.sh
```

Verify the number of completed reports:

```bash
grep -c "System health report completed." "logs/health-$(date +%F).log"
```

## Bash Concepts Demonstrated

- Variables and command substitution
- Interactive user input
- Conditional statements
- Numeric comparison operators
- Regular expressions
- Input validation
- For and while loops
- Arithmetic operations
- Functions and local variables
- Positional arguments
- Exit and return statuses
- Command pipelines
- Output redirection
- Persistent logging
- Cron scheduling
- Syntax validation

## Security & Cost Management

- Applied least-privilege file permissions.
- Executed scripts without unnecessary administrator privileges.
- Removed temporary scheduled automation after validation.
- Retained raw system logs locally.
- Deployed no additional AWS infrastructure.

## Project Results

| Achievement | Result |
|---|---|
| Bash Scripts Developed | 10 |
| Conditional Scenarios Passed | 3/3 |
| Repeated Memory Checks | 5/5 |
| Filesystem Paths Monitored | 3 |
| Verified Completed Reports | 55 |
| Additional AWS Infrastructure Costs | $0 |

## Limitations & Future Improvements

- Developed and tested in a local Ubuntu WSL2 environment.
- Scheduled execution depends on WSL and Cron availability.
- Filesystem paths are tailored to the current environment.
- Warning and critical thresholds are configurable training values.
- System load averages are reported rather than direct CPU utilization percentages.
- External notifications, automatic log retention, and comprehensive failure handling are not yet implemented.

Potential future improvements include AWS EC2 deployment, CloudWatch integration, SNS