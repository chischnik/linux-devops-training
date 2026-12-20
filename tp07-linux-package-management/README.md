# TP07 – Linux Package Management

## Overview

This practical lab focuses on Linux package management on Ubuntu Server 24.04 LTS. It covers software installation, package inspection, dependency management, repository configuration and package troubleshooting.

## Lab Environment

- Operating System: Ubuntu Server 24.04 LTS
- Virtualization: Oracle VirtualBox
- Shell: Bash
- Package format: Debian (`.deb`)
- Package management tools: APT, DPKG and dpkg-deb

## Project Structure

```text
tp07-linux-package-management/
├── exercises/
│   └── 01-package-management.md
├── packages/
│   └── tree_2.1.1-2ubuntu3.24.04.2_amd64.deb
├── scripts/
└── README.md
```

## Topics Covered

- Updating package indexes and listing available upgrades
- Searching for packages and inspecting package metadata
- Installing, removing and purging packages
- Inspecting installed packages with DPKG
- Downloading and examining local DEB archives
- Understanding dependencies and package integrity checks
- Inspecting Ubuntu repositories and APT priorities
- Managing manually installed and held packages

## Practical Exercises

Detailed commands and practical steps are available in:

[Package Management Exercises](exercises/01-package-management.md)

## Lab Results

- Successfully inspected installed packages such as `tree`, `htop` and `openssh-server`.
- Installed and tested `ncdu` for disk usage analysis, then removed it.
- Downloaded and inspected a local `tree` DEB archive.
- Verified package status and dependencies.
- Checked repository configuration and package priorities.
- Confirmed that no incomplete package installations or dependency errors were reported during the final checks.

## Course Documentation

The complete course, explanations, command reference and review questions are available in French:

**TP07 – Linux Package Management – Complete Course (French PDF)**

## Learning Objectives

This lab develops practical skills in Linux software administration, package lifecycle management, dependency troubleshooting and Ubuntu repository management.
