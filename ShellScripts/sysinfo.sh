#!/bin/bash
# sysinfo.sh - prints a quick system health report
# Usage: ./sysinfo.sh

echo "========== SYSTEM REPORT =========="
echo "Date      : $(date)"
echo "User      : $(whoami)"
echo "Hostname  : $(hostname)"
echo "OS        : $(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d '"' -f2)"
echo "Kernel    : $(uname -r)"
echo "Uptime    : $(uptime -p 2>/dev/null || uptime)"
echo
echo "--- Memory ---"
free -h | awk 'NR==1 || /Mem/'
echo
echo "--- Disk (root) ---"
df -h / | awk 'NR==2 {print "Used " $3 " of " $2 " (" $5 ")"}'

# Warn if the disk is more than 80% full
USAGE=$(df / | awk 'NR==2 {gsub("%",""); print $5}')
if [ "$USAGE" -gt 80 ]; then
    echo "WARNING: disk usage is above 80%"
else
    echo "Disk usage is healthy"
fi
echo
echo "--- Top 5 processes by memory ---"
ps aux --sort=-%mem | head -6 | awk '{print $1, $2, $4"%", $11}'
echo "==================================="
