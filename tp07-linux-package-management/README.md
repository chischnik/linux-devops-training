# TP07 – Linux Package Management

## Overview

This practical lab focuses on Linux package management on Ubuntu
Server 24.04 LTS. It covers software installation, package inspection,
dependency management, repository configuration, package troubleshooting
and Bash automation.

The project combines theoretical exercises with practical command-line
operations and automation scripts.

## Lab Environment

- Operating System: Ubuntu Server 24.04 LTS
- Virtualization: Oracle VirtualBox
- Shell: Bash
- Package format: Debian (`.deb`)
- Package management tools: APT, DPKG and dpkg-deb

## Learning Objectives

This lab develops practical skills in:

- Linux software administration.
- Package installation, removal and maintenance.
- Package lifecycle management.
- Dependency inspection and troubleshooting.
- Repository configuration and package priorities.
- Bash scripting and command automation.
- Safe execution of administrative operations.

## Topics Covered

- Updating package indexes and listing available upgrades.
- Searching for packages and inspecting package metadata.
- Installing, removing and purging packages.
- Inspecting installed packages with DPKG.
- Downloading and examining local DEB archives.
- Understanding dependencies and package integrity checks.
- Inspecting Ubuntu repositories and APT priorities.
- Managing manually installed and held packages.
- Automating package inventory and maintenance tasks.

## Project Structure

```text
tp07-linux-package-management/
├── exercises/
│   └── 01-package-management.md
├── packages/
│   └── tree_2.1.1-2ubuntu3.24.04.2_amd64.deb
├── scripts/
│   ├── 01-package-inventory.sh
│   ├── 02-package-search.sh
│   ├── 03-system-update-checker.sh
│   └── 04-package-maintenance.sh
├── README.md
└── README.md.backup
```

## Practical Exercises

Detailed commands and practical steps are available in:

[Package Management Exercises](exercises/01-package-management.md)

## Bash Automation Scripts

Four Bash scripts were developed to automate common package management tasks.

### 1. Package Inventory

File: `scripts/01-package-inventory.sh`

- Counts installed packages.
- Displays the first 20 installed packages.
- Shows package names and versions.

Execution:

```bash
./scripts/01-package-inventory.sh
### 2. Package Search

File: `scripts/02-package-search.sh`

- Searches configured repositories.
- Displays up to 10 matching results.
- Checks whether a package is installed.
- Displays its installed version.

Execution:

```bash
./scripts/02-package-search.sh curl
```

### 3. System Update Checker

File: `scripts/03-system-update-checker.sh`

- Checks administrator privileges.
- Refreshes APT package information.
- Lists available upgrades.
- Does not automatically install or upgrade packages.

Execution:

```bash
sudo ./scripts/03-system-update-checker.sh
```

### 4. Package Maintenance Tool

File: `scripts/04-package-maintenance.sh`

Interactive menu:

1. Install a package.
2. Remove a package.
3. Clean unused packages.
4. Show package information.
5. Exit.

Execution:

```bash
sudo ./scripts/04-package-maintenance.sh
```

Installation, removal and cleanup require user confirmation.


## Testing and Validation

All four scripts passed Bash syntax validation:

```bash
for script in scripts/*.sh; do
    bash -n "$script" || exit 1
done
## Lab Results

- Successfully inspected installed Linux packages.
- Tested package search and inventory scripts.
- Identified available Ubuntu package updates.
- Developed four Bash automation scripts.
- Verified administrator privilege handling.
- Tested safe cancellation of package operations.
- Confirmed successful Bash syntax validation for all scripts.

## Troubleshooting

### APT permission denied

APT system operations require administrator privileges.

Solution:

sudo apt update

Run the update checker and maintenance scripts using sudo.

### Bash syntax validation

bash -n scripts/01-package-inventory.sh

A return code of 0 indicates successful syntax validation.

### Script permissions

chmod +x scripts/script-name.sh

## Key Commands

| Command | Purpose |
|---|---|
| apt search | Search for packages |
| apt show | Display package information |
| apt update | Refresh repository information |
| apt list --upgradable | List available upgrades |
| dpkg -l | List installed packages |
| dpkg -s | Inspect package status |
| dpkg-deb -I | Inspect a DEB archive |
| bash -n | Check Bash syntax |
| chmod +x | Make a script executable |

## Safety Notes

- Use sudo only when administrative privileges are necessary.
- Review package operations before confirming them.
- Do not remove system packages without understanding their dependencies.
- The update checker does not automatically upgrade installed packages.
- Installation, removal and cleanup require user confirmation.

---

Project: TP07 – Linux Package Management
Platform: Ubuntu Server 24.04 LTS
Focus: Linux Administration, APT, DPKG and Bash Automation
