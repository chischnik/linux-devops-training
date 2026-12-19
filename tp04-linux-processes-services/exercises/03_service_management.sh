#!/bin/bash

# TP04 - Exercise 03: Service Management

set -e

SERVICE="cron"

echo "LINUX SERVICE MANAGEMENT"
echo "------------------------"

echo ""
echo "1. Checking service status..."
systemctl status "$SERVICE" --no-pager -l

echo ""
echo "2. Checking whether the service is active..."
systemctl is-active "$SERVICE"

echo ""
echo "3. Checking whether the service is enabled..."
systemctl is-enabled "$SERVICE"

echo ""
echo "4. Restarting the service..."
sudo systemctl restart "$SERVICE"

echo ""
echo "5. Verifying service after restart..."
systemctl is-active "$SERVICE"

echo ""
echo "Service management exercise completed."
