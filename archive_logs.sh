#!/bin/bash

# Task 1: Interactive Archival Script
# Follows EXACT requirements from assignment

echo "Select log to archive:"
echo "1) Heart Rate"
echo "2) Temperature"
echo "3) Water Usage"
read -p "Enter choice (1-3): " choice

case $choice in
    1)
        log_file="hospital_data/active_logs/heart_rate.log"
        archive_dir="hospital_data/log_archive/heart_data_archive"
        base_name="heart_rate"
        echo -e "\nArchiving heart_rate.log..."
        ;;
    2)
        log_file="hospital_data/active_logs/temperature.log"
        archive_dir="hospital_data/log_archive/temp_data_archive"
        base_name="temperature"
        echo -e "\nArchiving temperature.log..."
        ;;
    3)
        log_file="hospital_data/active_logs/water_usage.log"
        archive_dir="hospital_data/log_archive/water_data_archive"
        base_name="water_usage"
        echo -e "\nArchiving water_usage.log..."
        ;;
    *)
        echo "Error: Invalid input. Please enter 1, 2, or 3."
        exit 1
        ;;
esac

# Error handling: Check if log file exists
if [ ! -f "$log_file" ]; then
    echo "Error: $log_file not found."
    exit 1
fi

# Error handling: Create archive directory if it doesn't exist
mkdir -p "$archive_dir"

# Get current timestamp
timestamp=$(date +"%Y-%m-%d_%H:%M:%S")

# Create archive filename with timestamp
archive_name="${base_name}_${timestamp}.log"
archive_path="$archive_dir/$archive_name"

# Move the file to archive
mv "$log_file" "$archive_path"

# Create new empty log file for continued monitoring
touch "$log_file"

echo "Successfully archived to $archive_dir/$archive_name"
