# TP05 – Bash Automation

## Overview

This practical training covers Bash scripting and Linux automation on Ubuntu Server 24.04 LTS.

The objective is to develop reusable scripts for system administration, service monitoring, error handling and automated backups.

## Lab Environment

- OS: Ubuntu Server 24.04 LTS
- Virtualization: Oracle VirtualBox
- Shell: GNU Bash
- Environment: Linux DevOps Training VM

## Learning Objectives

- Work with Bash variables and user input.
- Implement conditional statements.
- Check files, directories and Linux services.
- Use `for` and `while` loops.
- Create reusable Bash functions.
- Handle errors and exit codes.
- Automate project backups.
- Verify archive integrity and manage backup retention.

## Practical Exercises

| Script | Topic |
|---|---|
| 01_variables.sh | Bash Variables |
| 02_user_input.sh | User Input |
| 03_service_check.sh | Service Status Check |
| 04_directory_check.sh | Directory Validation |
| 05_for_loop.sh | For Loops |
| 06_while_loop.sh | While Loops |
| 07_functions.sh | Bash Functions |
| 08_exit_status.sh | Exit Codes |
| 09_error_handling.sh | Error Handling |
| 10_backup.sh | Automated Backup |

## Final Project – Automated Backup

The final project implements a backup automation script that:

- Checks the source directory.
- Creates the backup destination if necessary.
- Generates timestamped `.tar.gz` archives.
- Excludes unnecessary directories such as `.git` and the old `backup` directory.
- Verifies archive integrity using `gzip -t`.
- Keeps the five most recent backups.
- Removes older archives automatically.

Backup location:

`/home/guyen/backups/projet-devops/`

## Validation

All ten Bash scripts passed the syntax validation using:

```bash
bash -n script_name.sh
