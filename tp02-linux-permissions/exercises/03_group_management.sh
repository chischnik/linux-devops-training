#!/bin/bash

# TP02 - Exercise 03: Group Management

set -e

GROUP_NAME="developers"
CURRENT_USER=$(whoami)

echo "LINUX GROUP MANAGEMENT EXERCISE"
echo "--------------------------------"

echo "Current user: $CURRENT_USER"

echo ""
echo "Checking group..."

if getent group "$GROUP_NAME"; then
    echo "Group $GROUP_NAME already exists."
else
    echo "Creating group $GROUP_NAME..."
    sudo groupadd "$GROUP_NAME"
fi

echo ""
echo "Adding user to group..."
sudo usermod -aG "$GROUP_NAME" "$CURRENT_USER"

echo ""
echo "Verifying group information:"
getent group "$GROUP_NAME"

echo ""
echo "Group management exercise completed."
echo "A new login session may be required to refresh group membership."
