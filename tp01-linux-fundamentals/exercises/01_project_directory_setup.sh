

#!/bin/bash

# Project deployment script

echo "================================"
echo "Starting deployment"
echo "================================"

PROJECT_DIR="$HOME/formation-linux/projet-devops"

if [ -d "$PROJECT_DIR" ]; then
    echo "Project directory exists."

    mkdir -p "$PROJECT_DIR/backup"
if [ -d "$PROJECT_DIR/backup" ]; then
    echo "Backup directory verification: OK"
else
    echo "Error: Backup directory could not be created."
    exit 1
fi

    echo "Backup directory is ready."
    echo "Deployment completed successfully."
else
    echo "Error: Project directory not found."
    exit 1
fi
