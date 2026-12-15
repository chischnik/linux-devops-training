#!/bin/bash

# TP05 - Module 5: Error Handling

set -euo pipefail

echo "Starting script..."

if ls /directory_that_does_not_exist; then
    echo "Directory check successful."
else
    echo "ERROR: Directory check failed."
fi

username="guyen"

echo "User: $username"
echo "Script completed."
