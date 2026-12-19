
# TP06 – Linux Cron Scheduling, Automation and Backup

## 1. Overview

This practical lab focuses on Linux task scheduling and Bash automation using Cron on Ubuntu Server 24.04.5 LTS.

The main objectives are:
- Schedule recurring tasks with Cron.
- Automate server health monitoring.
- Create compressed backups using tar and gzip.
- Verify backup integrity and test restoration.
- Monitor scheduled jobs and their execution logs.

## 2. Lab Environment

- Operating System: Ubuntu Server 24.04.5 LTS
- Virtualization: Oracle VirtualBox
- Hostname: SVR-L01
- Shell: Bash
- Task scheduler: Cron
- Time zone: Europe/Berlin

## 3. Project Structure

```text
tp06-cron-scheduling/
├── scripts/
│   ├── backup_tp06.sh
│   └── server_health_check.sh
├── backups/
├── backup.log
├── cron-runner.log
└── server_health.log
```

## 4. Bash Automation Scripts

### Server Health Check

`server_health_check.sh` collects:
- Hostname and system uptime.
- CPU load averages.
- RAM and swap usage.
- Disk space usage.
- SSH and Cron service status.

Results are appended to `server_health.log`.

### Automated Backup

`backup_tp06.sh`:
- Creates a timestamped archive.
- Uses tar and gzip compression.
- Excludes the backups directory.
- Checks the archive creation exit status.

Backup naming convention:

`tp06_backup_YYYY-MM-DD_HH-MM-SS.tar.gz`

## 5. Cron Scheduling

The following tasks were configured:

| Schedule | Task |
|---|---|
| Every 5 minutes | Cron test log |
| Every 5 minutes | Server health monitoring |
| Every day at 18:30 | TP06 backup |

The backup schedule uses the server's `Europe/Berlin` time zone.

Example:

```cron
30 18 * * * /home/guyen/formation-linux/projet-devops/tp06-cron-scheduling/scripts/backup_tp06.sh >> /home/guyen/formation-linux/projet-devops/tp06-cron-scheduling/backup.log 2>&1
```

## 6. Important Linux Commands

| Command | Purpose |
|---|---|
| `crontab -e` | Edit scheduled tasks |
| `crontab -l` | List scheduled tasks |
| `systemctl status cron` | Check Cron service |
| `journalctl -u cron` | Inspect Cron logs |
| `bash -n script.sh` | Check Bash syntax |
| `chmod 755 script.sh` | Set executable permissions |
| `tar -czf` | Create a compressed archive |
| `tar -tzf` | List archive contents |
| `tar -xzf` | Extract an archive |
| `timedatectl` | Inspect system time and time zone |

## 7. Backup and Restore Validation

The backup process was tested manually and automatically.

Validation included:
1. Creating timestamped backup archives.
2. Listing archive contents.
3. Excluding the backup directory to prevent recursive backups.
4. Extracting an archive into a temporary directory.
5. Verifying restored files.

## 8. Key Learnings

- Linux task scheduling with Cron.
- Cron expression syntax.
- Bash scripting and automation.
- System health monitoring.
- Standard output and error redirection.
- Log analysis and troubleshooting.
- Compressed backups and restoration.
- Linux time zone configuration.

## 9. Learning Outcome

This lab demonstrates practical Linux administration skills relevant to system administration, Cloud and DevOps engineering.
