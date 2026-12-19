#!/bin/bash

# TP02 - Exercise 04: Group Ownership

set -e

WORK_DIR="$HOME/tp02-permissions-test"
FILE="$WORK_DIR/application.log"
GROUP_NAME="developers"

echo "LINUX GROUP OWNERSHIP EXERCISE"
echo "--------------------------------"

mkdir -p "$WORK_DIR"
touch "$FILE"

echo "Initial file ownership:"
ls -l "$FILE"

echo ""
echo "Changing file group ownership..."
sudo chgrp "$GROUP_NAME" "$FILE"

echo ""
echo "Applying group read and write permissions..."
chmod 664 "$FILE"

echo ""
echo "Updated file ownership and permissions:"
ls -l "$FILE"

echo ""
echo "Verifying group ownership..."
stat -c "Owner: %U | Group: %G | Permissions: %A (%a)" "$FILE"

echo ""
echo "Group ownership exercise completed."
