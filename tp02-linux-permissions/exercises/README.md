# TP02 – Linux Permissions and User Management

## Overview

This practical lab covers Linux file permissions, user identification, group administration, and file ownership management.

The exercises were implemented and executed on Ubuntu Server 24.04 LTS running in Oracle VirtualBox.

## Lab Environment

- Operating System: Ubuntu Server 24.04 LTS
- Virtualization: Oracle VirtualBox
- Shell: GNU Bash
- Linux user: `guyen`
- Primary group: `guyen`
- Secondary groups: `sudo`, `developers`

## Exercise 01 – User Information

**Script:** `01_user_information.sh`

### Objective

Identify the current Linux user, inspect user and group information, and verify available administrative privileges.

### Commands Practiced

| Command | Description |
|---|---|
| `whoami` | Displays the current username |
| `id` | Displays UID, primary GID, and supplementary groups |
| `groups` | Lists the groups of the current user |
| `sudo -l` | Displays available sudo privileges |

### Execution

```bash
bash -n 01_user_information.sh
chmod +x 01_user_information.sh
./01_user_information.sh
```

### Observed Results

- Username: `guyen`
- UID: `1000`
- Primary GID: `1000` (`guyen`)
- Supplementary groups: `sudo`, `developers`
- Sudo privileges: `(ALL : ALL) ALL`

**Learning outcome:** Practiced Linux user identification, group inspection, and sudo privilege verification.

---

## Exercise 02 – File Permissions

**Script:** `02_file_permissions.sh`

### Objective

Create test files and configure their permissions using numeric values with `chmod`.

### Commands Practiced

| Command | Description |
|---|---|
| `touch` | Creates empty files |
| `chmod 755` | Grants full permissions to the owner and read/execute to group and others |
| `chmod 664` | Grants read/write to owner and group, and read-only to others |
| `ls -l` | Displays file permissions and ownership |

### Execution

```bash
bash -n 02_file_permissions.sh
chmod +x 02_file_permissions.sh
./02_file_permissions.sh
```

### Observed Results

Two test files were created:

- `script.sh`: `755` (`-rwxr-xr-x`)
- `application.log`: `664` (`-rw-rw-r--`)

### Permission Reference

| Numeric value | Owner | Group | Others |
|---|---|---|---|
| `755` | `rwx` | `r-x` | `r-x` |
| `664` | `rw-` | `rw-` | `r--` |

**Learning outcome:** Practiced Linux permission management and the relationship between symbolic and numeric permission representations.

---

## Exercise 03 – Group Management

**Script:** `03_group_management.sh`

### Objective

Check whether a Linux group exists, create it if necessary, and add the current user to the group.

### Commands Practiced

| Command | Description |
|---|---|
| `whoami` | Retrieves the current username |
| `getent group` | Checks group information |
| `groupadd` | Creates a Linux group |
| `usermod -aG` | Adds a user to a supplementary group |

### Execution

```bash
bash -n 03_group_management.sh
chmod +x 03_group_management.sh
./03_group_management.sh
```

### Observed Results

The script detected that the `developers` group already existed.

```text
developers:x:1001:guyen
Group developers already exists.
```

The script then executed the user group membership command and verified the group information.

**Learning outcome:** Practiced group creation checks, supplementary group management, and group membership verification.

---

## Exercise 04 – Group Ownership

**Script:** `04_group_ownership.sh`

### Objective

Change the group ownership of a file and verify its ownership and permissions.

### Commands Practiced

| Command | Description |
|---|---|
| `mkdir -p` | Creates the working directory if necessary |
| `touch` | Creates the test file |
| `chgrp` | Changes the group owner |
| `chmod 664` | Sets read/write permissions for owner and group |
| `ls -l` | Displays ownership and permissions |
| `stat` | Displays detailed file information |

### Execution

```bash
bash -n 04_group_ownership.sh
chmod +x 04_group_ownership.sh
./04_group_ownership.sh
```

### Observed Results

The file `application.log` was configured with:

```text
Owner: guyen
Group: developers
Permissions: -rw-rw-r-- (664)
```

The owner remained `guyen`, while the group ownership changed from `guyen` to `developers`.

**Learning outcome:** Practiced group ownership management and file permission verification.

---

## Exercise 05 – Permission Verification

**Script:** `05_permission_verification.sh`

### Objective

Verify file permissions, ownership, and group membership using Linux administration commands.

### Commands Practiced

| Command | Description |
|---|---|
| `chmod` | Configures file permissions |
| `stat -c` | Displays selected file metadata |
| `getent group` | Retrieves group information |
| `mkdir -p` | Creates the working directory |
| `touch` | Creates test files |

### Execution

```bash
bash -n 05_permission_verification.sh
chmod +x 05_permission_verification.sh
./05_permission_verification.sh
```

### Observed Results

| File | Owner | Group | Permissions |
|---|---|---|---|
| `script.sh` | `guyen` | `guyen` | `755` |
| `application.log` | `guyen` | `developers` | `664` |

The `developers` group was also successfully identified:

```text
developers:x:1001:guyen
```

**Learning outcome:** Practiced systematic verification of Linux file permissions, ownership, and group membership.

---

## Final Validation

All five Bash scripts were checked using `bash -n`.

| Exercise | Script | Syntax validation |
|---|---|---|
| 01 | `01_user_information.sh` | Passed |
| 02 | `02_file_permissions.sh` | Passed |
| 03 | `03_group_management.sh` | Passed |
| 04 | `04_group_ownership.sh` | Passed |
| 05 | `05_permission_verification.sh` | Passed |

All five scripts were also executed individually in the Ubuntu Server environment.

## Skills Acquired

- Linux user and group identification.
- Understanding UID and GID.
- Linux file permission management.
- Symbolic and numeric permission notation.
- User and group administration.
- Group ownership management.
- Sudo privilege inspection.
- File metadata verification.
- Bash scripting and syntax validation.

## Repository Structure

```text
tp02-linux-permissions/
└── exercises/
    ├── README.md
    ├── 01_user_information.sh
    ├── 02_file_permissions.sh
    ├── 03_group_management.sh
    ├── 04_group_ownership.sh
    └── 05_permission_verification.sh
```

## Conclusion

TP02 provided practical experience with Linux permissions, user administration, group management, and file ownership.

The exercises were implemented and tested on Ubuntu Server 24.04 LTS, providing a practical foundation for Linux system administration and DevOps engineering.
