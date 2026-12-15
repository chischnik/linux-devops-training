#!/bin/bash

# TP05 - Module 5: Exit Status

directory="/home/guyen/formation-linux/projet-devops/directory_that_does_not_exist"

if [ -d "$directory" ]; then
    echo "SUCCESS: Directory exists."
    exit 0
else
    echo "ERROR: Directory does not exist."
    exit 1
fi
