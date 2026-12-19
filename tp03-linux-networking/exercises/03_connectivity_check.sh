#!/bin/bash

# TP03 - Exercise 03: Network Connectivity Check

set -u

GATEWAY="10.0.2.2"
PUBLIC_IP="1.1.1.1"
DOMAIN="ubuntu.com"

echo "LINUX NETWORK CONNECTIVITY CHECK"
echo "--------------------------------"

echo ""
echo "1. Testing VirtualBox gateway..."
if ping -c 2 -W 3 "$GATEWAY" >/dev/null 2>&1; then
    echo "SUCCESS: Gateway is reachable."
else
    echo "WARNING: Gateway did not respond to ping."
fi

echo ""
echo "2. Testing public IP connectivity..."
if ping -c 2 -W 3 "$PUBLIC_IP" >/dev/null 2>&1; then
    echo "SUCCESS: Public IP is reachable."
else
    echo "WARNING: Public IP did not respond to ping."
fi

echo ""
echo "3. Testing DNS and HTTPS connectivity..."
if curl -fsSI --max-time 10 "https://$DOMAIN" >/dev/null 2>&1; then
    echo "SUCCESS: DNS resolution and HTTPS connection work."
else
    echo "WARNING: DNS or HTTPS connectivity failed."
fi

echo ""
echo "Connectivity check completed."
