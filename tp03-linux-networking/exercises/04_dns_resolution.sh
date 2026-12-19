#!/bin/bash

# TP03 - Exercise 04: DNS Resolution

set -e

DOMAIN="ubuntu.com"

echo "LINUX DNS RESOLUTION"
echo "--------------------"

echo ""
echo "1. DNS configuration:"
resolvectl status

echo ""
echo "2. DNS resolver configuration:"
cat /etc/resolv.conf

echo ""
echo "3. IPv4 address resolution:"
getent ahostsv4 "$DOMAIN"

echo ""
echo "4. IPv6 address resolution:"
getent ahostsv6 "$DOMAIN"

echo ""
echo "DNS resolution exercise completed."
