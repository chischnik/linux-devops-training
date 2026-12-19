#!/bin/bash

# TP02 - Exercise 01: User Information

set -e

echo "LINUX USER INFORMATION"
echo "----------------------"

echo "Current username:"
whoami

echo ""
echo "User ID and group information:"
id

echo ""
echo "User groups:"
groups

echo ""
echo "Available sudo privileges:"
sudo -l

echo ""
echo "User information check completed."
