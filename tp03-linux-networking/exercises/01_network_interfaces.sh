#!/bin/bash

# TP03 - Exercise 01: Network Interfaces

set -e

echo "LINUX NETWORK INTERFACES"
echo "------------------------"

echo ""
echo "Network interfaces overview:"
ip -br link

echo ""
echo "IP addresses:"
ip -br addr

echo ""
echo "Detailed information for enp0s3:"
ip link show enp0s3

echo ""
echo "Network interface check completed."
