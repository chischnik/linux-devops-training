#!/bin/bash

# Check available system package updates without installing them.

# Check for administrator privileges.
if [[ "$EUID" -ne 0 ]]; then
    echo "ERROR: Administrator privileges are required."
    echo "Please run this script using: sudo $0"
    exit 1
fi

echo "========================================"
echo "       SYSTEM UPDATE CHECKER"
echo "========================================"
echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo

echo "Checking package information..."
echo "----------------------------------------"

if ! apt-get update -qq; then
    echo "ERROR: Unable to refresh package information."
    exit 1
fi

echo
echo "Checking available upgrades..."
echo "----------------------------------------"

apt list --upgradable 2>/dev/null

echo
echo "Update check completed."
echo "No packages have been installed or upgraded."
