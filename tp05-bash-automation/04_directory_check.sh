#!/bin/bash

# TP05 - Module 2: Directory Check

directory="/home/guyen/formation-linux/projet-devops/test-directory"

if [ -d "$directory" ]; then
    echo "SUCCESS: Directory exists."
else
    echo "WARNING: Directory does not exist."
    mkdir -p "$directory"
    echo "Directory created successfully."
fi
