#!/bin/bash
# backup.sh - creates a timestamped .tar.gz backup of a folder
# Author: Tanishk Choudhary
# Usage: ./ShellScripts/backup.sh <source-folder>

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"

# 1. Check that an argument was given
if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

# 2. Check that the folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: folder '$SOURCE' does not exist."
    exit 1
fi

# 3. Create the backup folder and the archive name
mkdir -p "$BACKUP_DIR"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVE="backup_${TIMESTAMP}.tar.gz"

SOURCE_ABS=$(cd "$SOURCE" && pwd)
tar -czf "$BACKUP_DIR/$ARCHIVE" -C "$(dirname "$SOURCE_ABS")" "$(basename "$SOURCE_ABS")" 2>/dev/null
STATUS=$?

# 4. Print the result and 5. append one line to the log
if [ $STATUS -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_DIR/$ARCHIVE" | cut -f1)
    echo "Backup successful!"
    echo "File: $BACKUP_DIR/$ARCHIVE"
    echo "Size: $SIZE"
    echo "$TIMESTAMP | SUCCESS | $SOURCE_ABS -> $ARCHIVE ($SIZE)" >> "$LOG_FILE"
else
    echo "Backup failed for '$SOURCE'."
    echo "$TIMESTAMP | FAILED  | $SOURCE_ABS" >> "$LOG_FILE"
    exit 1
fi
