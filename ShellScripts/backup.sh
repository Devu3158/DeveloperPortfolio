#!/bin/bash

# Name: Dev Anand
# Roll Number: 2601730247

SOURCE="$1"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_FILE="$BACKUP_DIR/backup.log"

if [ -z "$SOURCE" ]; then
    echo "Error: Please provide a source folder."
    exit 1
fi

if [ ! -d "$SOURCE" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

mkdir -p "$BACKUP_DIR"

ARCHIVE="$BACKUP_DIR/backup_$DATE.tar.gz"

if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$ARCHIVE" | cut -f1)

    echo "Backup created successfully!"
    echo "File: $ARCHIVE"
    echo "Size: $SIZE"

    echo "[$(date)] SUCCESS: $ARCHIVE ($SIZE)" >> "$LOG_FILE"
    echo "Report generated successfully."
else
    echo "Backup failed!"
    echo "[$(date)] FAILED: $SOURCE" >> "$LOG_FILE"
    exit 1
fi
