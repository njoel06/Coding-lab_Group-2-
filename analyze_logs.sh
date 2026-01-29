#!/bin/bash

# Task 2: Intelligent Analysis Script
# Follows EXACT requirements from assignment

echo "Select log file to analyze:"
echo "1) Heart Rate (heart_rate.log)"
echo "2) Temperature (temperature.log)"
echo "3) Water Usage (water_usage.log)"
read -p "Enter choice (1-3): " choice

case $choice in
    1)
        log_file="hospital_data/active_logs/heart_rate.log"
        log_type="Heart Rate"
        ;;
    2)
        log_file="hospital_data/active_logs/temperature.log"
        log_type="Temperature"
        ;;
    3)
        log_file="hospital_data/active_logs/water_usage.log"
        log_type="Water Usage"
        ;;
    *)
        echo "Error: Invalid input. Please enter 1, 2, or 3."
        exit 1
        ;;
esac

# Check if log file exists
if [ ! -f "$log_file" ]; then
    echo "Error: $log_type log not found in hospital_data/active_logs/"
    exit 1
fi

# Check if log file has content
if [ ! -s "$log_file" ]; then
    echo "Warning: $log_type log is empty. No data to analyze."
    exit 0
fi

echo -e "\n=== $log_type Analysis Report ==="
echo "Generated: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Log file: $(basename "$log_file")"
echo "Total entries: $(wc -l < "$log_file")"
echo ""

# Count occurrences of each device
echo "Device Statistics:"
echo "-----------------"
awk '{print $3}' "$log_file" | sort | uniq -c | sort -nr

# For heart rate: calculate statistics
if [ "$log_type" = "Heart Rate" ]; then
    echo ""
    echo "Heart Rate Statistics (bpm):"
    echo "---------------------------"
    avg=$(awk '{sum+=$4} END {if(NR>0) print sum/NR}' "$log_file" 2>/dev/null)
    min=$(awk 'NR==1 {min=$4} $4<min {min=$4} END {print min}' "$log_file" 2>/dev/null)
    max=$(awk 'NR==1 {max=$4} $4>max {max=$4} END {print max}' "$log_file" 2>/dev/null)
    echo "Average: $avg"
    echo "Minimum: $min"
    echo "Maximum: $max"
fi

# Append results to analysis report
report_file="hospital_data/reports/analysis_report.txt"
mkdir -p "$(dirname "$report_file")"

{
echo ""
echo "=== $log_type Analysis ==="
echo "Timestamp: $(date '+%Y-%m-%d %H:%M:%S')"
echo "File: $(basename "$log_file")"
echo "Total entries: $(wc -l < "$log_file")"
echo ""
echo "Device Counts:"
awk '{print $3}' "$log_file" | sort | uniq -c | sort -nr
echo "========================"
} >> "$report_file"

echo -e "\nAnalysis complete. Results appended to $report_file"
