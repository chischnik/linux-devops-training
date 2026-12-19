#!/bin/bash

# TP04 - Exercise 05: System Health Check

set -e

echo "LINUX SYSTEM HEALTH CHECK"
echo "-------------------------"

echo ""
echo "1. Hostname and operating system:"
hostnamectl

echo ""
echo "2. System uptime:"
uptime

echo ""
echo "3. Memory usage:"
free -h

echo ""
echo "4. Disk space usage:"
df -h /

echo ""
echo "5. CPU information:"
nproc

echo ""
echo "6. Failed systemd units:"
systemctl --failed --no-pager

echo ""
echo "7. SSH service status:"
systemctl is-active ssh

echo ""
echo "8. Cron service status:"
systemctl is-active cron

echo ""
echo "System health check completed."
