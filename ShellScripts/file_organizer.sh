#!/bin/bash
# file_organizer.sh - sorts files in a folder into subfolders by type
# Usage: ./file_organizer.sh <folder>

TARGET="${1:-.}"

if [ ! -d "$TARGET" ]; then
    echo "Error: '$TARGET' is not a folder"
    exit 1
fi

count=0
for file in "$TARGET"/*; do
    [ -f "$file" ] || continue          # skip folders
    case "${file,,}" in
        *.jpg|*.jpeg|*.png|*.gif) dir="Images" ;;
        *.pdf|*.doc|*.docx|*.txt|*.md) dir="Documents" ;;
        *.mp3|*.wav) dir="Music" ;;
        *.mp4|*.mkv) dir="Videos" ;;
        *.sh|*.py|*.c|*.java|*.js) dir="Code" ;;
        *.zip|*.tar|*.gz) dir="Archives" ;;
        *) dir="Others" ;;
    esac
    mkdir -p "$TARGET/$dir"
    mv "$file" "$TARGET/$dir/"
    echo "Moved $(basename "$file") -> $dir/"
    count=$((count + 1))
done

echo "Done. $count file(s) organized."
