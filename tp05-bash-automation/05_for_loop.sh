#!/bin/bash

# TP05 - Module 3: For Loop

servers=("web01" "web02" "db01" "monitoring")

for server in "${servers[@]}"
do
    echo "Checking server: $server"
    echo "------------------------"
done

echo "All servers checked."
