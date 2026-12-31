#!/bin/bash

# Display an inventory of installed Debian packages.

set -o pipefail

echo "========================================"
echo "       LINUX PACKAGE INVENTORY"
echo "========================================"
echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo

PACKAGE_COUNT=$(dpkg-query -W -f='${db:Status-Abbrev}\n' 2>/dev/null | grep -c '^ii ')

echo "Total installed packages: $PACKAGE_COUNT"
echo
echo "Installed packages (first 20):"
echo "----------------------------------------"

dpkg-query -W -f='${binary:Package}\t${Version}\n' 2>/dev/null \
    | sort \
    | head -n 20

echo
echo "Inventory completed."
