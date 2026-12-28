#!/bin/bash

# TP08 - Linux Storage Management
# Script: Mount Point Monitoring
# Purpose: Check mount point availability and identify mounted devices.

# Default mount points to monitor
MOUNT_POINTS=(
    "/"
    "/mnt/tp08-test"
    "/mnt/application-data"
)

EXIT_STATUS=0

echo "======================================"
echo "       MOUNT POINT MONITORING"
echo "======================================"

for MOUNT_POINT in "${MOUNT_POINTS[@]}"; do
    echo
    echo "Checking: $MOUNT_POINT"

    if [ ! -d "$MOUNT_POINT" ]; then
        echo "ERROR: Directory does not exist: $MOUNT_POINT"
        EXIT_STATUS=1
        continue
    fi

    if findmnt --mountpoint "$MOUNT_POINT" > /dev/null; then
        SOURCE=$(findmnt -n -o SOURCE --mountpoint "$MOUNT_POINT")
        FSTYPE=$(findmnt -n -o FSTYPE --mountpoint "$MOUNT_POINT")

        echo "STATUS: Mounted"
        echo "SOURCE: $SOURCE"
        echo "FILESYSTEM: $FSTYPE"
    else
        echo "WARNING: Directory exists but is not a mount point."
        EXIT_STATUS=1
    fi
done 
echo
echo "======================================"

if [ "$EXIT_STATUS" -eq 0 ]; then
    echo "RESULT: All mount points are available."
else
    echo "RESULT: One or more mount points have problems."
fi

echo "======================================"

exit "$EXIT_STATUS"
