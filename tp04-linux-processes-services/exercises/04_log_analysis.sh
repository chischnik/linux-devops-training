#!/bin/bash

# TP04 - Exercise 04: Log Analysis

set -e

echo "LINUX SYSTEM LOG ANALYSIS"
echo "-------------------------"

echo ""
echo "1. Last 10 system log entries:"
sudo journalctl -n 10 --no-pager

echo ""
echo "2. Recent cron service logs:"
sudo journalctl -u cron -n 10 --no-pager

echo ""
echo "3. Recent SSH service logs:"
sudo journalctl -u ssh -n 10 --no-pager

echo ""
echo "4. System errors from the last hour:"
sudo journalctl -p err --since "1 hour ago" --no-pager

echo ""
echo "5. Failed systemd units:"
systemctl --failed --no-pager

echo ""
echo "Log analysis completed."
