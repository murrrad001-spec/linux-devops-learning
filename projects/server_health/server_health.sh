#!/bin/bash
uptime_info=$(uptime -p)
disk_usage=$(df -h / | awk 'NR==2 {print $5}')
disk_percent=${disk_usage%\%}
    if (( disk_percent >= 80 )); then
        disk_status="WARNING"
    else
        disk_status="OK"
    fi
ram_usage=$(free | awk 'NR==2 {printf "%.0f%%\\n", ($2-$7)/$2*100}')
ram_percent=${ram_usage%\%}
    if (( ram_percent >= 80 )); then
        ram_status="WARNING"
    else
        ram_status="OK"
    fi
if [[ "$disk_status" == "WARNING" || "$ram_status" == "WARNING" ]]; then
    overall_status="WARNING"
else
    overall_status="HEALTHY"
fi

echo "==== SERVER HEALTH ===="
echo "Disk usage: $disk_usage"
echo "Memory usage: $ram_usage"
echo "Disk status: $disk_status"
echo "Memory status: $ram_status"
echo "Overall status: $overall_status"
echo "Uptime: $uptime_info"
