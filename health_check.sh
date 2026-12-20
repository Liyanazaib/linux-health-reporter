
#!/bin/bash

echo "================================"
echo "      SERVER HEALTH REPORT"
echo "================================"

echo "DATE: $(date)"

# CPU USAGE
echo ""
echo "CPU USAGE:"

cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{printf "%.2f", 100-$8}')
echo "$cpu_usage%"

# MEMORY USAGE
echo ""
echo "MEMORY USAGE:"

memory_usage=$(free | awk '/^Mem:/ {printf "%.2f", ($3/$2)*100}')
echo "$memory_usage%"

# DISK USAGE
echo ""
echo "DISK USAGE:"

disk_usage=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')
echo "$disk_usage%"

# FAILED SERVICES
echo ""
echo "FAILED SERVICES:"

failed_services=$(systemctl --failed --no-legend --no-pager 2>/dev/null)

if [ -n "$failed_services" ]; then
    echo "$failed_services"
else
    echo "No failed services"
fi

# LIMIT ALERTS
echo ""
echo "========== ALERTS =========="

if awk -v v="$cpu_usage" 'BEGIN {exit !(v > 80)}'; then
    echo "WARNING: High CPU usage!"
fi

if awk -v v="$memory_usage" 'BEGIN {exit !(v > 85)}'; then
    echo "WARNING: High memory usage!"
fi

if [ "$disk_usage" -gt 90 ]; then
    echo "WARNING: Disk space is low!"
fi

if [ -n "$failed_services" ]; then
    echo "WARNING: Failed services detected!"
fi

echo "============================"
echo "REPORT COMPLETED"
echo "============================"

