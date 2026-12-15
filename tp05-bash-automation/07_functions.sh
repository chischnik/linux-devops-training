#!/bin/bash

# TP05 - Module 4: Bash Functions

check_service() {
    local service="$1"

    if systemctl is-active --quiet "$service"; then
        echo "SUCCESS: $service is running."
    else
        echo "WARNING: $service is not running."
    fi
}

check_service "ssh"
check_service "cron"
