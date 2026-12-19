#!/bin/bash

LOG_FILE="/home/guyen/formation-linux/projet-devops/tp06-cron-scheduling/server_health.log"

echo "====================================" >> "$LOG_FILE"
echo "SERVER HEALTH CHECK: $(date)" >> "$LOG_FILE"
echo "====================================" >> "$LOG_FILE"

echo "Hostname:" >> "$LOG_FILE"
hostname >> "$LOG_FILE"

echo "System uptime:" >> "$LOG_FILE"
uptime >> "$LOG_FILE"

echo "Memory usage:" >> "$LOG_FILE"
free -h >> "$LOG_FILE"

echo "Disk usage:" >> "$LOG_FILE"
df -h / >> "$LOG_FILE"

echo "SSH service status:" >> "$LOG_FILE"
systemctl is-active ssh >> "$LOG_FILE"

echo "Cron service status:" >> "$LOG_FILE"
systemctl is-active cron >> "$LOG_FILE"

echo "Health check completed." >> "$LOG_FILE"
echo "" >> "$LOG_FILE"
