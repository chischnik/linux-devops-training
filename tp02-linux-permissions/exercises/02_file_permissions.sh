#!/bin/bash

# TP02 - Exercise 02: Linux File Permissions

set -e

WORK_DIR="$HOME/tp02-permissions-test"

echo "LINUX FILE PERMISSIONS EXERCISE"
echo "--------------------------------"

mkdir -p "$WORK_DIR"
cd "$WORK_DIR"

echo "Creating test files..."
touch script.sh application.log

echo "Initial permissions:"
ls -l

echo ""
echo "Setting script permissions to 755..."
chmod 755 script.sh

echo "Setting log permissions to 664..."
chmod 664 application.log

echo ""
echo "Updated permissions:"
ls -l

echo ""
echo "Numeric permission explanation:"
echo "755 = rwxr-xr-x"
echo "664 = rw-rw-r--"

echo ""
echo "Permission exercise completed."
