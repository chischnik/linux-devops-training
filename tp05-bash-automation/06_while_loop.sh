#!/bin/bash

# TP05 - Module 3: While Loop

attempt=1
max_attempts=5

while [ "$attempt" -le "$max_attempts" ]
do
    echo "Checking system... Attempt $attempt"
    ((attempt++))
done

echo "All checks completed."
