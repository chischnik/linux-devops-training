# TP04 – Linux Process Management and Services

## Overview

This practical lab focuses on Linux process management, systemd service administration, system log analysis, and server health monitoring.

The exercises were implemented and executed on Ubuntu Server 24.04.5 LTS running in Oracle VirtualBox.

## Lab Environment

- Operating System: Ubuntu Server 24.04.5 LTS
- Kernel: Linux 6.8.0-155-generic
- Virtualization: Oracle VirtualBox
- VM Name: SVR-L01
- Architecture: x86-64
- CPU: 4 logical processors
- Memory: 3.8 GiB
- Shell: GNU Bash
- Remote Administration: SSH

## Exercise 01 – Process Monitoring

**Script:** `01_process_monitoring.sh`

### Objective

Inspect running processes, identify SSH processes, and monitor system resource consumption.

### Commands Practiced

- `ps` – Displays process information.
- `pgrep -a` – Searches for processes by name.
- `free -h` – Displays memory usage.
- `uptime` – Displays system uptime and load averages.
- `ps aux --sort=-%cpu` – Lists processes sorted by CPU consumption.

### Observed Results

- SSH processes successfully identified.
- Total memory: approximately 3.8 GiB.
- Available memory: approximately 3.4 GiB.
- Low system load during the lab.

## Exercise 02 – Process Control

**Script:** `02_process_control.sh`

### Objective

Create, inspect, and terminate a background process using Linux signals.

### Commands Practiced

- `sleep 300 &` – Starts a background process.
- `$!` – Retrieves the PID of the most recently started background process.
- `ps -p` – Displays information about a specific process.
- `kill -15` – Sends SIGTERM to request graceful termination.
- `kill -0` – Checks process existence and signal permissions.

### Observed Results

- A background `sleep` process was started.
- Its PID and parent PID were identified.
- The process was successfully terminated using SIGTERM.

## Exercise 03 – Service Management

**Script:** `03_service_management.sh`

### Objective

Inspect and manage a Linux systemd service.

### Commands Practiced

- `systemctl status` – Displays detailed service status.
- `systemctl is-active` – Checks whether a service is running.
- `systemctl is-enabled` – Checks whether a service is enabled at boot.
- `systemctl restart` – Restarts a service.

### Practical Test

The `cron` service was used for the practical exercise.

### Observed Results

- The cron service was active.
- The service was enabled at boot.
- The service was successfully restarted.
- The service remained active after restarting.

The SSH service was not stopped or modified during this lab.

## Exercise 04 – Log Analysis

**Script:** `04_log_analysis.sh`

### Objective

Inspect system logs, investigate service events, and identify errors and failed systemd units.

### Commands Practiced

- `journalctl -n` – Displays recent system log entries.
- `journalctl -u cron` – Filters cron service logs.
- `journalctl -u ssh` – Filters SSH service logs.
- `journalctl -p err` – Filters error-priority messages.
- `--since "1 hour ago"` – Limits log queries to a time range.
- `systemctl --failed` – Lists failed systemd units.

### Observed Results

- Cron restart events were identified in the logs.
- SSH service startup and connection events were inspected.
- No error-priority journal entries were found during the queried hour.
- No failed systemd units were reported.

## Exercise 05 – System Health Check

**Script:** `05_system_health_check.sh`

### Objective

Collect essential system information and perform a basic server health assessment.

### Commands Practiced

- `hostnamectl` – Displays hostname and operating system information.
- `uptime` – Displays uptime and load averages.
- `free -h` – Checks memory usage.
- `df -h /` – Checks root filesystem capacity.
- `nproc` – Displays the number of logical CPUs.
- `systemctl --failed` – Checks for failed systemd units.
- `systemctl is-active` – Checks service availability.

### Observed Results

- Operating System: Ubuntu Server 24.04.5 LTS
- CPU: 4 logical processors
- Total Memory: approximately 3.8 GiB
- Available Memory: approximately 3.4 GiB
- Root Filesystem Usage: 15%
- Available Disk Space: approximately 21 GiB
- SSH Service: active
- Cron Service: active
- Failed systemd Units: 0

## Final Validation

All five Bash scripts passed syntax validation using `bash -n`.

| Exercise | Script | Validation |
|---|---|---|
| 01 | `01_process_monitoring.sh` | Passed |
| 02 | `02_process_control.sh` | Passed |
| 03 | `03_service_management.sh` | Passed |
| 04 | `04_log_analysis.sh` | Passed |
| 05 | `05_system_health_check.sh` | Passed |

All five scripts were executed and tested in the Ubuntu Server environment.

## Skills Acquired

- Linux process inspection and monitoring.
- Process lifecycle management.
- Linux signals and background processes.
- systemd service administration.
- System journal analysis with journalctl.
- Server resource monitoring.
- Basic Linux troubleshooting.
- Bash scripting and syntax validation.

## Repository Structure

```text
tp04-linux-processes-services/
└── exercises/
    ├── README.md
    ├── 01_process_monitoring.sh
    ├── 02_process_control.sh
    ├── 03_service_management.sh
    ├── 04_log_analysis.sh
    └── 05_system_health_check.sh
```

## Conclusion

This lab provided hands-on experience with Linux process management, service administration, system logging, and basic server health assessment.

The exercises demonstrate practical skills relevant to Linux system administration, infrastructure monitoring, and DevOps operations.
