#!/bin/bash

SOURCE_DIR="$HOME/Documents"
BACKUP_DIR="$HOME/backup"
LOG_FILE="$BACKUP_DIR/backup_log.txt"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$DATE.tar.gz"

mkdir -p "$BACKUP_DIR"

echo "=============================="
echo " Linux Backup and Monitoring "
echo "=============================="

if [ -d "$SOURCE_DIR" ]; then
    tar -czf "$BACKUP_FILE" "$SOURCE_DIR"
    echo "$(date): Backup created: $BACKUP_FILE" >> "$LOG_FILE"
    echo "Backup completed successfully."
else
    echo "$(date): Source directory not found: $SOURCE_DIR" >> "$LOG_FILE"
    echo "Source directory not found."
fi

echo
echo "---- Disk Usage ----"
df -h /

echo
echo "---- Memory Usage ----"
free -h

echo
echo "---- Backup Directory Size ----"
du -sh "$BACKUP_DIR"

AVAILABLE=$(df / | awk 'NR==2 {print $4}')
if [ "$AVAILABLE" -lt 1048576 ]; then
    echo
    echo "Warning: Low disk space."
    echo "$(date): Warning - low disk space." >> "$LOG_FILE"
fi
