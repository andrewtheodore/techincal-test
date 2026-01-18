#!/bin/bash
# Data Cleansing Script
# Automatically deletes files older than 1 month (30 days) from /home/cron

# Configuration
DATA_PATH="/home/cron"
RETENTION_DAYS=30

# Check if directory exists
if [ ! -d "$DATA_PATH" ]; then
    echo "[$(date)] Error: Directory $DATA_PATH does not exist"
    exit 1
fi

# Find and delete files older than 30 days
# Only delete .csv files matching the pattern cron_*
DELETED_COUNT=0

while IFS= read -r file; do
    if [ -f "$file" ]; then
        rm -f "$file"
        echo "[$(date)] Deleted: $file" >> "${DATA_PATH}/cleanup.log"
        ((DELETED_COUNT++))
    fi
done < <(find "$DATA_PATH" -name "cron_*.csv" -type f -mtime +$RETENTION_DAYS 2>/dev/null)

echo "[$(date)] Cleanup completed. Deleted $DELETED_COUNT files older than $RETENTION_DAYS days" | tee -a "${DATA_PATH}/cleanup.log"
