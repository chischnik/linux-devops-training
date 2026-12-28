
# TP08 - Linux Storage Management and Automation

![Linux](https://img.shields.io/badge/Linux-Ubuntu%20Server-E95420?logo=ubuntu&logoColor=white)
![Bash](https://img.shields.io/badge/Shell-Bash-4EAA25?logo=gnubash&logoColor=white)
![Automation](https://img.shields.io/badge/Automation-Cron-blue)
![Status](https://img.shields.io/badge/Project-Completed-success)

## 1. Project Overview

This project focuses on Linux storage administration, disk monitoring, filesystem management, Bash scripting, and task automation.

The objective is to develop practical Linux administration skills by creating Bash scripts that inspect storage devices, monitor filesystem usage, check mount points, generate storage reports, and automate monitoring tasks using Cron.

The project was developed and tested in an Ubuntu Server 24.04 environment running inside VirtualBox.

## 2. Learning Objectives

- Inspect disks, partitions, and filesystems.
- Monitor available disk space and filesystem usage.
- Understand and manage Linux mount points.
- Work with loop devices and filesystem images.
- Generate automated storage reports.
- Develop Bash scripts for system monitoring.
- Handle errors and exit codes.
- Schedule recurring tasks using Cron.
- Maintain logs for monitoring and troubleshooting.

## 3. Technologies and Tools

| Technology | Purpose |
|---|---|
| Ubuntu Server 24.04 | Linux environment |
| Bash | Shell scripting and automation |
| lsblk | Block device inspection |
| blkid | Filesystem identification |
| df | Disk space monitoring |
| du | Directory usage analysis |
| findmnt | Mount point inspection |
| mount / umount | Filesystem mounting |
| mkfs | Filesystem creation |
| e2fsck | Filesystem consistency checking |
| systemctl | Service management |
| Cron | Scheduled task automation |
| Nano | Text editor |
| Git / GitHub | Version control |

## 4. Project Structure

```text
tp08-linux-storage-management/
│
├── exercises/
│   ├── 01-disk-inspection.sh
│   ├── 02-mount-monitor.sh
│   ├── 03-storage-report.sh
│   ├── 04-storage-health-check.sh
│   └── 05-automated-storage-monitoring.sh
│
├── docs/
│
└── README.md
```

## 5. Practical Exercises

### Exercise 01 - Disk Inspection and Monitoring

Script: `01-disk-inspection.sh`

Purpose:
- Display block devices and partitions.
- Identify filesystem types.
- Monitor filesystem usage.
- Detect disk usage above a configurable threshold.

Main commands:
- `lsblk`
- `blkid`
- `df`
- `awk`

Default monitoring threshold: 80%.

The script returns:
- Exit code 0: Normal storage usage.
- Exit code 1: Usage threshold reached or exceeded.

### Exercise 02 - Mount Point Monitoring

Script: `02-mount-monitor.sh`

Purpose:
- Verify whether required mount points exist.
- Check whether filesystems are actually mounted.
- Display the source device and filesystem type.
- Detect missing or unmounted mount points.

The monitoring targets include:
- `/`
- `/mnt/tp08-test`
- `/mnt/application-data`

### Exercise 03 - Automated Storage Reporting

Script: `03-storage-report.sh`

Purpose:

Generate timestamped storage reports and preserve historical reports.

Each report includes:
- Hostname and execution date.
- Block devices and filesystems.
- Disk space usage.
- Storage threshold alerts.
- Final execution status.

Reports are stored in:

`~/tp08-lab/reports/`

Each execution generates a new report file.

### Exercise 04 - Storage Health Check

Script: `04-storage-health-check.sh`

Purpose:

Perform a general storage health check.

The script verifies:
- Availability of required Linux commands.
- Mount point status.
- Filesystem usage thresholds.
- Block device information.

It also supports a configurable threshold through an environment variable.

Example:

```bash
THRESHOLD=80 ./04-storage-health-check.sh
```

Exit codes:
- `0`: Storage health check passed.
- `1`: A problem was detected.

### Exercise 05 - Automated Storage Monitoring

Script: `05-automated-storage-monitoring.sh`

Purpose:

Automate storage health checks and record execution results.

The script:
1. Checks the availability of the health-check script.
2. Executes the storage health check.
3. Captures its exit code.
4. Records execution details.
5. Preserves monitoring history.

Logs are stored in:

`~/tp08-lab/logs/`

## 6. Installation and Usage

Clone the repository:

```bash
git clone https://github.com/chischnik/linux-devops-training.git
```

Navigate to the project:

```bash
cd linux-devops-training/tp08-linux-storage-management
```

Make the scripts executable:

```bash
chmod +x exercises/*.sh
```

Run the exercises individually:

```bash
./exercises/01-disk-inspection.sh
./exercises/02-mount-monitor.sh
./exercises/03-storage-report.sh
./exercises/04-storage-health-check.sh
./exercises/05-automated-storage-monitoring.sh
```

Note: Exercise 05 expects the Exercise 04 script to be available at the configured path under the user's home directory.

## 7. Cron Automation

Cron is used to execute the storage monitoring script automatically.

Current configuration:

```cron
*/15 * * * * /home/guyen/formation-linux/projet-devops/tp08-linux-storage-management/exercises/05-automated-storage-monitoring.sh >> /home/guyen/tp08-lab/logs/cron-monitoring.log 2>&1
```

This configuration executes the storage monitoring script every 15 minutes.

Useful commands:

```bash
# Open the current user's Cron configuration
crontab -e

# Display scheduled tasks
crontab -l

# Check Cron service status
systemctl is-active cron

# View Cron monitoring logs
tail -n 40 ~/tp08-lab/logs/cron-monitoring.log
```

## 8. Testing and Validation

The scripts were tested in an Ubuntu Server 24.04 virtual machine.

Validation included:

- Bash syntax checks using `bash -n`.
- Manual execution of all five scripts.
- Disk usage threshold testing.
- Mount point verification.
- Timestamped report generation.
- Storage health check validation.
- Exit code verification.
- Automated execution through Cron.
- Log file inspection.

Example threshold test:

```bash
THRESHOLD=1 ./exercises/04-storage-health-check.sh
echo $?
```

Expected result when a monitored filesystem reaches the threshold:

```text
RESULT: STORAGE HEALTH CHECK FAILED
1
```

Normal monitoring test:

```bash
./exercises/04-storage-health-check.sh
echo $?
```

Expected result:

```text
RESULT: STORAGE HEALTH CHECK PASSED
0
```

## 9. Skills Demonstrated

Through this project, I practiced:

- Linux storage administration.
- Disk and partition inspection.
- Filesystem management.
- Mounting and unmounting filesystems.
- Bash scripting and automation.
- Conditional statements and loops.
- Environment variables.
- Error handling and exit codes.
- System monitoring.
- Cron scheduling.
- Log management and troubleshooting.
- Practical Linux system administration.

## 10. Author and Environment

**Project:** TP08 - Linux Storage Management and Automation

**Environment:** Ubuntu Server 24.04 LTS

**Virtualization:** Oracle VirtualBox

**Shell:** Bash

**Version Control:** Git and GitHub

**GitHub:** https://github.com/chischnik/linux-devops-training

