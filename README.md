
# Linux DevOps Training

## Environment
- OS: Ubuntu Server 24.04 LTS
- Virtualization: Oracle VirtualBox
- Shell: Bash

## Project Structure
- `scripts/`: Automation scripts
- `logs/`: Application logs
- `backup/`: Backup directory

## Practical Exercises

### TP1 - Linux Fundamentals
- Directory navigation
- File and directory management
- Basic Linux commands

### TP2 - Linux Permissions and Users
- File permissions with chmod
- User and group management
- Group ownership with chgrp

### TP3 - Bash Scripting
- Variables and conditions
- Directory existence checks
- Automated directory creation
- Error handling
- Deployment script execution

## Deployment Script

The `scripts/deploy.sh` script checks whether the project directory exists, creates a backup directory if necessary, and verifies its creation.

## Execution

```bash
chmod +x scripts/deploy.sh
./scripts/deploy.sh
```

