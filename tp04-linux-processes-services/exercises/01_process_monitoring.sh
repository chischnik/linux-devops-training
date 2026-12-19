#!/bin/bash

# TP04 - Exercise 01: Process Monitoring

set -e

echo "LINUX PROCESS MONITORING"
echo "------------------------"

echo ""
echo "1. Current user processes:"
ps -u "$USER" -o pid,ppid,stat,%cpu,%mem,comm

echo ""
echo "2. Searching for SSH processes:"
pgrep -a ssh || echo "No SSH process found."

echo ""
echo "3. System memory:"
free -h

echo ""
echo "4. System uptime and load average:"
uptime

echo ""
echo "5. Top CPU-consuming processes:"
ps aux --sort=-%cpu | head -n 6

echo ""
echo "Process monitoring completed."
