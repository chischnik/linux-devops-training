# TP04 – Linux Process Management & Services

## Overview

This practical lab covers Linux process management, systemd service administration, system logs, and basic system troubleshooting.

The lab was performed on Ubuntu Server 24.04.5 LTS running in VirtualBox.

## Lab Environment

- Operating System: Ubuntu Server 24.04.5 LTS
- Virtual Machine: SVR-L01
- Hypervisor: Oracle VirtualBox
- Network Mode: NAT
- SSH Access: Port forwarding (2222 → 22)
- RAM: 4 GB

## Topics Covered

### 1. Process Management

- Process inspection using `ps` and `ps aux`
- Process identification using `pgrep`
- Real-time monitoring with `top` and `htop`
- Background processes using `&`
- Process termination using `kill`, SIGTERM and SIGKILL
- Job control using `jobs`, `bg` and `fg`

### 2. Service Management with systemd

- Checking service status with `systemctl`
- Inspecting enabled and active services
- Starting, stopping and restarting services
- Practical exercises with the SSH and cron services

### 3. Log Management with journalctl

- Reading system logs
- Filtering logs by service
- Monitoring logs in real time
- Filtering logs by priority and time
- Inspecting SSH and cron activity

### 4. System Troubleshooting

- Checking failed systemd units
- Monitoring memory usage with `free`
- Checking system load with `uptime`
- Inspecting kernel error messages

## Practical Results

The following observations were recorded during the lab:

- SSH service: active and enabled
- Cron service: active and enabled at the end of the lab
- Failed systemd units: none reported
- Available memory: approximately 3.4 GiB
- System load average: 0.05 / 0.07 / 0.03
- No kernel error-priority entries during the last hour checked

Historical system warnings and errors were also examined. Their root causes were not investigated further in this lab.

## Key Learnings

- Understand Linux process states and lifecycle.
- Monitor and control running processes.
- Manage foreground and background jobs.
- Administer Linux services using systemd.
- Analyze system logs with journalctl.
- Perform basic system health checks and troubleshooting.

## Course Documentation

[Download the complete TP04 course (PDF)](TP4_Linux_Process_Management_Services_Complete_Course_EN.pdf)
