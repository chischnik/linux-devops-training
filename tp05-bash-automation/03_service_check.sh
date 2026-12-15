#!/bin/bash

# TP05 - Module 2: Service Status Check

service="ssh"

if systemctl is-active --quiet "$service"; then
    echo "SUCCESS: $service service is running."
else
    echo "WARNING: $service service is not running."
fi
