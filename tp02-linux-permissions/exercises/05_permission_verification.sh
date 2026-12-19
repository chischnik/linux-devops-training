#!/bin/bash

# TP02 - Exercise 05: Permission Verification

set -e

WORK_DIR="$HOME/tp02-permissions-test"
SCRIPT_FILE="$WORK_DIR/script.sh"
LOG_FILE="$WORK_DIR/application.log"

echo "LINUX PERMISSION VERIFICATION"
echo "-----------------------------"

mkdir -p "$WORK_DIR"
touch "$SCRIPT_FILE" "$LOG_FILE"

echo "Configuring permissions..."
chmod 755 "$SCRIPT_FILE"
chmod 664 "$LOG_FILE"

echo ""
echo "Checking script permissions:"
stat -c "%n | %A | %a" "$SCRIPT_FILE"

echo ""
echo "Checking log permissions:"
stat -c "%n | %A | %a" "$LOG_FILE"

echo ""
echo "Checking file ownership:"
stat -c "%n | Owner: %U | Group: %G" "$SCRIPT_FILE" "$LOG_FILE"

echo ""
echo "Checking developers group:"
getent group developers

echo ""
echo "Permission verification completed."
