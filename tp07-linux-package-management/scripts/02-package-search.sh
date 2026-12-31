#!/bin/bash

# Search for packages and check their installation status.

if [ -z "$1" ]; then
    echo "Usage: $0 <package-name>"
    exit 1
fi

PACKAGE="$1"

echo "========================================"
echo "          PACKAGE SEARCH"
echo "========================================"
echo "Search term: $PACKAGE"
echo

echo "Repository search:"
echo "----------------------------------------"
apt-cache search "$PACKAGE" | head -n 10

echo
echo "Installation status:"
echo "----------------------------------------"

if dpkg-query -W -f='${db:Status-Abbrev}' "$PACKAGE" 2>/dev/null | grep -q '^ii'; then
    echo "$PACKAGE is installed."
    dpkg-query -W -f='Name: ${binary:Package}\nVersion: ${Version}\n' "$PACKAGE"
else
    echo "$PACKAGE is not installed (or was not found by its exact package name)."
fi
