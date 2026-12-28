#!/bin/bash

# TP08 - Linux Storage Management
# Script: Automated Storage Reporting
# Purpose: Generate timestamped storage reports.

# Configuration
REPORT_DIR="$HOME/tp08-lab/reports"
THRESHOLD=80

# Create report directory if it does not exist
mkdir -p "$REPORT_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Report file
REPORT_FILE="$REPORT_DIR/storage-report-$TIMESTAMP.txt"
# Generate report header
{
    echo "=========================================="
    echo "       LINUX STORAGE REPORT"
    echo "=========================================="
    echo
    echo "Hostname: $(hostname)"
    echo "Date: $(date)"
    echo "Threshold: ${THRESHOLD}%"
    echo
} > "$REPORT_FILE"
# Block devices and filesystems
{
    echo
    echo "[1] BLOCK DEVICES AND FILESYSTEMS"
    echo "------------------------------------------"
    lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS
    echo
} >> "$REPORT_FILE"
# Disk space usage
{
    echo
    echo "[2] DISK SPACE USAGE"
    echo "------------------------------------------"
    df -h -x tmpfs -x devtmpfs
    echo
} >> "$REPORT_FILE"
# Storage usage alerts
{
    echo
    echo "[3] STORAGE USAGE ALERTS"
    echo "------------------------------------------"

    df -P -x tmpfs -x devtmpfs | awk -v limit="$THRESHOLD" '
    NR > 1 {
        usage = $5
        gsub(/%/, "", usage)

        if (usage >= limit) {
            printf "WARNING: %s is at %s%% usage (threshold: %s%%)\n", $6, usage, limit
            found = 1
        }
    }

    END {
        if (!found) {
            print "OK: All monitored filesystems are below the threshold."
        }
    }'

    echo
} >> "$REPORT_FILE"
# Final report summary
{
    echo
    echo "=========================================="
    echo "REPORT COMPLETED"
    echo "=========================================="
} >> "$REPORT_FILE"

# Display report location
echo "Storage report generated successfully:"
echo "$REPORT_FILE"
