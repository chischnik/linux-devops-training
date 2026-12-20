# Exercise 01 – Linux Package Management

## Objective
Learn how to manage software packages on Ubuntu Server 24.04 LTS using APT, DPKG and dpkg-deb.

## Exercise 1 – Update package indexes

```bash
sudo apt update
apt list --upgradable
```

**Purpose:**
- Refresh package indexes from configured repositories.
- List packages with available upgrades.

## Exercise 2 – Search and inspect packages

```bash
apt search htop
apt show htop
apt policy tree
```

**Purpose:**
- Search for packages.
- Inspect package metadata, dependencies and versions.
- Identify the installed and candidate versions.

## Exercise 3 – Inspect installed packages

```bash
dpkg -s tree
dpkg -l | grep openssh-server
dpkg -L tree
dpkg -S /usr/bin/tree
```

**Purpose:**
- Inspect installation status.
- List installed package files.
- Identify which package owns a file.

## Exercise 4 – Install and remove a package

```bash
dpkg -s ncdu
sudo apt install ncdu
ncdu /
sudo apt remove --simulate ncdu
sudo apt remove ncdu
dpkg -s ncdu
```

**Purpose:**
- Install a disk usage analysis tool.
- Explore disk usage interactively.
- Simulate and perform package removal.

## Exercise 5 – Download and inspect a DEB package

```bash
mkdir -p packages
cd packages
apt download tree
dpkg-deb --info tree_2.1.1-2ubuntu3.24.04.2_amd64.deb
dpkg-deb --contents tree_2.1.1-2ubuntu3.24.04.2_amd64.deb
```

**Purpose:**
- Download a package without installing it.
- Inspect package metadata and archive contents.

## Exercise 6 – Package integrity and dependency checks

```bash
sudo dpkg --audit
sudo apt-get check
sudo apt --fix-broken install
```

**Purpose:**
- Detect incomplete package installations.
- Check dependency consistency.
- Learn the command used to repair broken dependencies.

Note: `sudo apt-get check` completed successfully during this lab.

## Exercise 7 – Repository configuration

```bash
ls -l /etc/apt/sources.list.d/
cat /etc/apt/sources.list.d/ubuntu.sources
apt-cache policy
```

**Purpose:**
- Inspect configured Ubuntu repositories.
- Understand repository suites and components.
- Examine package priorities.

## Exercise 8 – Package installation marks

```bash
apt-mark showhold
apt-mark showmanual
```

**Purpose:**
- Identify packages held back from upgrades.
- List packages marked as manually installed.

## Exercise 9 – Final system checks

```bash
sudo apt autoremove --simulate
apt list --upgradable
sudo dpkg --audit
sudo apt-get check
```

**Observed results:**
- No held packages were listed.
- No unnecessary packages were proposed for removal.
- No incomplete package installation was reported.
- Dependency checks completed without errors.
- No upgradable packages were listed at the end of the lab.

## Key Learnings

- Understand the difference between APT and DPKG.
- Manage packages and dependencies.
- Inspect local DEB archives.
- Understand Ubuntu repository configuration.
- Diagnose package management issues safely.
