#!/bin/bash

# TP03 - Exercise 05: Network Diagnostics

set -e

echo "LINUX NETWORK DIAGNOSTICS"
echo "-------------------------"

echo ""
echo "1. Network interfaces:"
ip -br addr

echo ""
echo "2. Routing table:"
ip route

echo ""
echo "3. Listening network sockets:"
ss -tuln

echo ""
echo "4. SSH service status:"
systemctl is-active ssh

echo ""
echo "5. Recent network-related kernel messages:"
sudo journalctl -k -n 10 --no-pager

echo ""
echo "Network diagnostics completed."
