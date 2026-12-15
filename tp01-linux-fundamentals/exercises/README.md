# TP01 – Linux Fundamentals: Practical Exercises

## Overview

This practical lab covers fundamental Linux administration skills using Ubuntu Server 24.04 LTS.

The exercises focus on Linux navigation, file and directory management, Bash scripting, output redirection, log management, and file searching.

All five exercises were implemented and executed in a VirtualBox Ubuntu Server environment.

## Lab Environment

- Operating System: Ubuntu Server 24.04 LTS
- Virtualization: Oracle VirtualBox
- Shell: GNU Bash
- Linux user: `guyen`
- Project directory: `/home/guyen/formation-linux/projet-devops`

## Exercise 01 – Project Directory Setup

**Script:** `01_project_directory_setup.sh`

### Objective

Check whether a project directory exists, create a backup subdirectory, and verify that the directory is available.

### Concepts Practiced

- Bash shebang: `#!/bin/bash`
- Variables and environment variables: `$HOME`
- Conditional statements: `if`, `else`, `fi`
- Directory validation: `-d`
- Directory creation: `mkdir -p`
- Exit codes: `exit 1`
- Terminal output: `echo`

### Execution

```bash
bash -n 01_project_directory_setup.sh
chmod +x 01_project_directory_setup.sh
./01_project_directory_setup.sh
```

### Observed Result

```text
Starting deployment
Project directory exists.
Backup directory verification: OK
Backup directory is ready.
Deployment completed successfully.
```

The backup directory was verified at:

`/home/guyen/formation-linux/projet-devops/backup`

**Learning outcome:** Practiced conditional execution, directory validation, and automated directory creation with Bash.

---

## Exercise 02 – Linux Navigation

**Script:** `02_linux_navigation.sh`

### Objective

Navigate through the Linux directory hierarchy and inspect the contents of the project directory.

### Commands Practiced

| Command | Description |
|---|---|
| `pwd` | Display the current working directory |
| `cd` | Change the current directory |
| `cd "$HOME"` | Navigate to the user's home directory |
| `ls -la` | List all directory entries, including hidden files |
| `|| exit 1` | Stop the script if a directory change fails |

### Execution

```bash
bash -n 02_linux_navigation.sh
chmod +x 02_linux_navigation.sh
./02_linux_navigation.sh
```

### Observed Result

The script successfully displayed:

- Current directory: `/home/guyen/formation-linux/projet-devops`
- Home directory: `/home/guyen`
- Project directory: `/home/guyen/formation-linux/projet-devops`
- Project contents, including hidden files and directories.

**Learning outcome:** Practiced Linux navigation, absolute paths, environment variables, and directory inspection.

---

## Exercise 03 – File and Directory Management

**Script:** `03_file_management.sh`

### Objective

Create directories and files, write content, copy files, rename files, and display their contents.

### Commands Practiced

| Command | Description |
|---|---|
| `mkdir -p` | Create a directory and missing parent directories |
| `cd` | Change the working directory |
| `touch` | Create empty files |
| `echo` | Write text to the terminal or a file |
| `cp` | Copy files |
| `mv` | Move or rename files |
| `cat` | Display file contents |
| `ls -lh` | List files with human-readable sizes |

### Execution

```bash
bash -n 03_file_management.sh
chmod +x 03_file_management.sh
./03_file_management.sh
```

### Observed Result

The script created the following directory and files:

```text
tp01-file-management/
├── linux_commands.txt
├── notes.txt
└── notes_backup.txt
```

The file `notes.txt` was copied to `notes_backup.txt`, and `commands.txt` was renamed to `linux_commands.txt`.

**Learning outcome:** Practiced basic Linux file operations, file copying, renaming, and content inspection.

---

## Exercise 04 – Output Redirection and Log Management

**Script:** `04_redirections_and_logs.sh`

### Objective

Create a log directory, write application messages to a log file, append additional messages, and inspect the resulting file.

### Commands and Operators Practiced

| Command / Operator | Description |
|---|---|
| `mkdir -p` | Create the log directory |
| `>` | Create or overwrite a file |
| `>>` | Append content without overwriting existing lines |
| `cat` | Display log contents |
| `ls -lh` | Inspect the log file and its size |
| `set -e` | Exit when an unhandled command failure occurs |

### Execution

```bash
bash -n 04_redirections_and_logs.sh
chmod +x 04_redirections_and_logs.sh
./04_redirections_and_logs.sh
```

### Observed Result

Log file:

`/home/guyen/tp01-logs/application.log`

Content:

```text
Application started
Checking database connection
Checking web service
Application running successfully
```

The resulting log file size was 103 bytes.

### Important Concept

The difference between `>` and `>>` is essential for log management:

- `>` replaces the existing file content.
- `>>` appends new content while preserving existing lines.

**Learning outcome:** Practiced output redirection and basic application log management.

---

## Exercise 05 – File Search with find

**Script:** `05_file_search.sh`

### Objective

Search for Markdown files, Bash scripts, and log files inside the Linux DevOps project.

### Commands Practiced

| Command / Option | Description |
|---|---|
| `find` | Search for files and directories |
| `-type f` | Select regular files |
| `-name "*.md"` | Search for Markdown files |
| `-name "*.sh"` | Search for Bash scripts |
| `-name "*.log"` | Search for log files |
| `PROJECT_DIR` | Store the project directory path |

### Execution

```bash
bash -n 05_file_search.sh
chmod +x 05_file_search.sh
./05_file_search.sh
```

### Observed Result

The script successfully located:

1. Markdown files, including project documentation and README files.
2. Bash scripts, including the TP01 exercises and TP05 automation scripts.
3. Log files, including `logs/application.log`.

The search was performed recursively inside the project directory.

**Learning outcome:** Practiced file discovery, filename filtering, and recursive directory searches using `find`.

---

## Final Validation

All five Bash scripts were checked for syntax errors using `bash -n` and executed individually.

| Exercise | Script | Validation |
|---|---|---|
| 01 | `01_project_directory_setup.sh` | Passed |
| 02 | `02_linux_navigation.sh` | Passed |
| 03 | `03_file_management.sh` | Passed |
| 04 | `04_redirections_and_logs.sh` | Passed |
| 05 | `05_file_search.sh` | Passed |

## Skills Acquired

After completing these exercises, the following practical skills were developed:

- Linux command-line navigation.
- File and directory management.
- Understanding Linux paths and environment variables.
- Basic Bash scripting.
- Conditional statements and error handling.
- File copying and renaming.
- Output redirection.
- Basic log file management.
- Recursive file searching.
- Bash syntax validation and script execution.

## Repository Structure

```text
tp01-linux-fundamentals/
└── exercises/
    ├── README.md
    ├── 01_project_directory_setup.sh
    ├── 02_linux_navigation.sh
    ├── 03_file_management.sh
    ├── 04_redirections_and_logs.sh
    └── 05_file_search.sh
```

## Conclusion

TP01 provided hands-on experience with essential Linux commands and basic Bash automation.

The exercises were implemented and tested on Ubuntu Server 24.04 LTS. They provide a practical foundation for further Linux administration, shell scripting, and DevOps training.
