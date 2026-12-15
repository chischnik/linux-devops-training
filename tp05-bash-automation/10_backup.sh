#!/bin/bash

# TP05 - Final Project: Automated Backup

set -euo pipefail

SOURCE_DIR="/home/guyen/formation-linux/projet-devops"
BACKUP_DIR="/home/guyen/backups/projet-devops"
DATE=$(date +%Y%m%d_%H%M%S)

echo "================================"
echo "       AUTOMATED BACKUP"
echo "================================"

echo "Source: $SOURCE_DIR"
echo "Backup destination: $BACKUP_DIR"
echo "Backup date: $DATE"

# Check source directory
if [ ! -d "$SOURCE_DIR" ]; then
    echo "ERROR: Source directory does not exist."
    exit 1
fi

# Create backup directory if necessary
mkdir -p "$BACKUP_DIR"

echo "Source directory verified."
echo "Backup directory is ready."
# Create compressed backup archive
ARCHIVE="$BACKUP_DIR/project_backup_$DATE.tar.gz"

echo "Creating backup archive..."
tar -czf "$ARCHIVE" \
    --exclude="$(basename "$SOURCE_DIR")/.git" \
    --exclude="$(basename "$SOURCE_DIR")/backup" \
    -C "$(dirname "$SOURCE_DIR")" \
    "$(basename "$SOURCE_DIR")"

echo "Backup created successfully."
echo "Archive: $ARCHIVE"
# Verify backup integrity
echo "Verifying backup integrity..."

if gzip -t "$ARCHIVE"; then
    echo "SUCCESS: Backup integrity verified."
else
    echo "ERROR: Backup archive is corrupted."
    exit 1
fi

echo "Backup process completed successfully."
# Keep only the 5 most recent backups
echo "Cleaning old backups..."

find "$BACKUP_DIR" -maxdepth 1 -type f -name "project_backup_*.tar.gz" -printf '%T@ %p\n' |
    sort -rn |
    tail -n +6 |
    cut -d' ' -f2- |
    while IFS= read -r old_backup; do
        echo "Deleting old backup: $old_backup"
        rm -- "$old_backup"
    done

echo "Backup retention policy applied."
