#!/bin/bash

# Threshold values
CPU_LIMIT=80
MEMORY_LIMIT=80
DISK_LIMIT=80
PROCESS_LIMIT=500

# Collect system information
CPU=$(LC_ALL=C top -bn2 -d 1 | awk '/Cpu\(s\)/ {idle=$8} END {printf "%.0f", 100-idle}')

MEMORY=$(free | awk '/Mem:/ {printf "%.0f", ($2-$7)/$2 * 100}')

DISK=$(df -P / | awk 'NR==2 {gsub(/%/,"",$5); print $5}')

PROCESSES=$(ps -e --no-headers | wc -l)

# Display system health report
echo "================================"
echo "     SYSTEM HEALTH REPORT"
echo "================================"

echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "CPU Usage: $CPU%"
echo "Memory Usage: $MEMORY%"
echo "Disk Usage: $DISK%"
echo "Running Processes: $PROCESSES"

echo "================================"

# Check threshold limits
if [ "$CPU" -gt "$CPU_LIMIT" ]; then
    echo "ALERT: High CPU Usage!"
fi

if [ "$MEMORY" -gt "$MEMORY_LIMIT" ]; then
    echo "ALERT: High Memory Usage!"
fi

if [ "$DISK" -gt "$DISK_LIMIT" ]; then
    echo "ALERT: High Disk Usage!"
fi

if [ "$PROCESSES" -gt "$PROCESS_LIMIT" ]; then
    echo "ALERT: Too Many Processes!"
fi

if [ "$CPU" -le "$CPU_LIMIT" ] &&
   [ "$MEMORY" -le "$MEMORY_LIMIT" ] &&
   [ "$DISK" -le "$DISK_LIMIT" ] &&
   [ "$PROCESSES" -le "$PROCESS_LIMIT" ]; then
    echo "STATUS: System is Healthy"
fi

echo "================================"