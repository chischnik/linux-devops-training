#!/bin/bash

SOURCE="/home/guyen/formation-linux/projet-devops/tp06-cron-scheduling"
BACKUP_DIR="/home/guyen/formation-linux/projet-devops/tp06-cron-scheduling/backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

BACKUP_FILE="$BACKUP_DIR/tp06_backup_$DATE.tar.gz"

echo "Starting TP06 backup..."
echo "Source: $SOURCE"

tar -czf "$BACKUP_FILE" \
    --exclude="tp06-cron-scheduling/backups" \
    -C "$(dirname "$SOURCE")" \
    "$(basename "$SOURCE")"

if [ $? -eq 0 ]; then
    echo "SUCCESS: Backup created: $BACKUP_FILE"
else
    echo "ERROR: Backup failed!"
    exit 1
fi
