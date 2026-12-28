#!/bin/bash

# TP08 - Linux Storage Management
# Script: Storage Health Check
# Purpose: Check filesystem usage and mount point health.

# Configuration
THRESHOLD="${THRESHOLD:-80}"
MOUNT_POINTS=(
    "/"
    "/mnt/tp08-test"
)

EXIT_STATUS=0

echo "=========================================="
echo "        STORAGE HEALTH CHECK"
echo "=========================================="
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Usage threshold: ${THRESHOLD}%"
echo

# 1. Check required commands
echo "[1] REQUIRED COMMANDS"
echo "------------------------------------------"

for COMMAND in df findmnt lsblk; do
    if command -v "$COMMAND" >/dev/null 2>&1; then
        echo "OK: $COMMAND is available."
    else
        echo "ERROR: $COMMAND is missing."
        EXIT_STATUS=1
    fi
done

echo

# 2. Check mount points
echo "[2] MOUNT POINT HEALTH"
echo "------------------------------------------"

for MOUNT_POINT in "${MOUNT_POINTS[@]}"; do
    if findmnt --mountpoint "$MOUNT_POINT" >/dev/null 2>&1; then
        SOURCE=$(findmnt -n -o SOURCE --mountpoint "$MOUNT_POINT")
        FSTYPE=$(findmnt -n -o FSTYPE --mountpoint "$MOUNT_POINT")

        echo "OK: $MOUNT_POINT is mounted."
        echo "    Source: $SOURCE"
        echo "    Filesystem: $FSTYPE"
    else
        echo "ERROR: $MOUNT_POINT is not mounted."
        EXIT_STATUS=1
    fi
done

echo

# 3. Check filesystem usage
echo "[3] FILESYSTEM USAGE"
echo "------------------------------------------"

if ! df -P -x tmpfs -x devtmpfs | awk -v limit="$THRESHOLD" '
NR > 1 {
    usage = $5
    gsub(/%/, "", usage)

    if (usage >= limit) {
        printf "WARNING: %s usage is %s%% (threshold: %s%%)\n", $6, usage, limit
        found = 1
    }
}

END {
    if (!found) {
        print "OK: All filesystems are below the threshold."
        exit 0
    }

    exit 1
}'; then
    EXIT_STATUS=1
fi

echo

# 4. Display block devices
echo "[4] BLOCK DEVICE OVERVIEW"
echo "------------------------------------------"
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS

echo

# 5. Final health status
echo "=========================================="

if [ "$EXIT_STATUS" -eq 0 ]; then
    echo "RESULT: STORAGE HEALTH CHECK PASSED"
else
    echo "RESULT: STORAGE HEALTH CHECK FAILED"
fi

echo "=========================================="

exit "$EXIT_STATUS"
