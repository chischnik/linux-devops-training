
#!/bin/bash

# TP08 - Linux Storage Management
# Script: Automated Storage Monitoring
# Purpose: Run storage health checks and save results to log files.

# Configuration
SCRIPT_DIR="$HOME/formation-linux/projet-devops/tp08-linux-storage-management/exercises"
HEALTH_CHECK="$SCRIPT_DIR/04-storage-health-check.sh"
LOG_DIR="$HOME/tp08-lab/logs"
LOG_FILE="$LOG_DIR/storage-monitoring.log"

# Create log directory if it does not exist
mkdir -p "$LOG_DIR"

# Timestamp
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")

# Check that the health-check script exists
if [ ! -x "$HEALTH_CHECK" ]; then
    echo "ERROR: Health-check script is missing or not executable."
    exit 1
fi

# Run storage health check and save output
{
    echo
    echo "=========================================="
    echo "STORAGE MONITORING EXECUTION"
    echo "Timestamp: $TIMESTAMP"
    echo "=========================================="

    "$HEALTH_CHECK"
    CHECK_STATUS=$?

    if [ "$CHECK_STATUS" -eq 0 ]; then
        echo "Monitoring result: SUCCESS"
    else
        echo "Monitoring result: WARNING - Check failed"
    fi

    echo "Exit code: $CHECK_STATUS"
    echo "=========================================="

} >> "$LOG_FILE" 2>&1

# Display execution summary
echo "Storage monitoring completed."
echo "Log file: $LOG_FILE"

exit "$CHECK_STATUS"
