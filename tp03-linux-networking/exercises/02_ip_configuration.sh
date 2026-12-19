#!/bin/bash

# TP03 - Exercise 02: IP Configuration and Routing

set -e

echo "LINUX IP CONFIGURATION AND ROUTING"
echo "----------------------------------"

echo ""
echo "IPv4 configuration:"
ip -4 addr show

echo ""
echo "Routing table:"
ip route

echo ""
echo "Default gateway:"
ip route show default

echo ""
echo "Interface configuration:"
ip addr show enp0s3

echo ""
echo "IP configuration check completed."
