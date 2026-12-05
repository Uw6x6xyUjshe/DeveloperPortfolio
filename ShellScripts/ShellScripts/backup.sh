cat << 'EOF' > ShellScripts/backup.sh
#!/bin/bash
# Author: Kunal Singh Thakur
# Roll Number: 2601010003
# GitHub: https://github.com/Uw6x6xyUjshe
# Description: Creates a timestamped compressed backup of a given folder.

if [ "$#" -ne 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="$1"

if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Folder '$SOURCE_FOLDER' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")
BACKUP_FILENAME="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="${BACKUP_DIR}/${BACKUP_FILENAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

tar -czf "$BACKUP_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")" 2>/dev/null

if [ $? -eq 0 ]; then
    BACKUP_SIZE=$(du -h "$BACKUP_PATH" | cut -f1)
    echo "Backup created successfully: $BACKUP_FILENAME (Size:$BACKUP_SIZE)"
    echo "$(date "+%Y-%m-%d %H:%M:%S") | SUCCESS | $BACKUP_FILENAME \vert{} Size:$BACKUP_SIZE | Source: $SOURCE_FOLDER" >> "$LOG_FILE"
else
    echo "Error: Backup failed for '$SOURCE_FOLDER'."
    echo "$(date "+%Y-%m-%d %H:%M:%S") | FAILED | Source: $SOURCE_FOLDER" >> "$LOG_FILE"
    exit 1
fi
EOF

