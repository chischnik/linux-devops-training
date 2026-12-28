
#!/bin/bash

# TP08 - Linux Storage Management
# Script: Disk Inspection
# Purpose: Inspect disks, filesystems and disk usage.

set -o nounset

echo "========================================"
echo "       LINUX DISK INSPECTION"
echo "========================================"

echo
echo "[1] SYSTEM INFORMATION"
echo "Hostname: $(hostname)"
echo "Date: $(date)"

echo
echo "[2] BLOCK DEVICES AND FILESYSTEMS"
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS

echo
echo "[3] FILESYSTEM UUIDS"
sudo blkid

echo
echo "[4] DISK SPACE USAGE"
df -hT

echo
echo "[5] DISK USAGE ALERTS"
THRESHOLD="${THRESHOLD:-80}"

ALERT_STATUS=0

if ! df -P -x tmpfs -x devtmpfs | awk -v limit="$THRESHOLD" '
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

    if (found) {
        exit 1
    }
}
'; then
    ALERT_STATUS=1
fi

echo
echo "========================================"
echo "       INSPECTION COMPLETED"
echo "========================================"
exit "$ALERT_STATUS"
