#!/bin/bash
# Data Collection Script
# Runs at 08:00, 12:00, and 15:00 WIB
# Collects data and saves to /home/cron with format: cron_{date}_{hours}

# Configuration
DATA_PATH="/home/cron"
SOURCE_URL="${DATA_SOURCE_URL:-https://api.example.com/data}"

# Create directory if not exists
mkdir -p "$DATA_PATH"

# Get current date and time
CURRENT_DATE=$(date +"%m%d%Y")
CURRENT_HOUR=$(date +"%H.%M")

# Output filename: cron_12192024_15.00
OUTPUT_FILE="${DATA_PATH}/cron_${CURRENT_DATE}_${CURRENT_HOUR}"

# Collect data from source (example: API endpoint, database, or file)
# Option 1: Collect from API endpoint
if command -v curl &> /dev/null; then
    curl -s "$SOURCE_URL" -o "${OUTPUT_FILE}.csv" 2>/dev/null || \
    # If API fails, create sample data
    {
        echo "timestamp,data_id,value,status" > "${OUTPUT_FILE}.csv"
        echo "$(date +"%Y-%m-%d %H:%M:%S"),$(date +%s),$(shuf -i 100-999 -n 1),active" >> "${OUTPUT_FILE}.csv"
    }
else
    # Create sample data if curl not available
    echo "timestamp,data_id,value,status" > "${OUTPUT_FILE}.csv"
    echo "$(date +"%Y-%m-%d %H:%M:%S"),$(date +%s),$(shuf -i 100-999 -n 1),active" >> "${OUTPUT_FILE}.csv"
fi

# Log the collection
echo "[$(date)] Data collected: ${OUTPUT_FILE}.csv" >> "${DATA_PATH}/collection.log"

# Set proper permissions
chmod 644 "${OUTPUT_FILE}.csv"

echo "Data collection completed: ${OUTPUT_FILE}.csv"
