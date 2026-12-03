#!/bin/bash
# backup.sh - creates a timestamped .tar.gz backup of a folder
# Usage: ./backup.sh <source_folder> [destination_folder]

SOURCE="$1"
DEST="${2:-$HOME/backups}"

# Check that a source folder was given and exists
if [ -z "$SOURCE" ]; then
    echo "Usage: $0 <source_folder> [destination_folder]"
    exit 1
fi
if [ ! -d "$SOURCE" ]; then
    echo "Error: '$SOURCE' is not a folder"
    exit 1
fi

mkdir -p "$DEST"
STAMP=$(date +%Y%m%d_%H%M%S)
NAME="$(basename "$SOURCE")_backup_$STAMP.tar.gz"

tar -czf "$DEST/$NAME" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

if [ $? -eq 0 ]; then
    echo "Backup created: $DEST/$NAME"
    echo "Size: $(du -h "$DEST/$NAME" | cut -f1)"
    echo "$(date): backed up $SOURCE -> $DEST/$NAME" >> "$DEST/backup.log"
else
    echo "Backup failed"
    exit 1
fi
