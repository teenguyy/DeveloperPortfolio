#!/bin/bash
# sysinfo.sh - prints a formatted system information report
# Author: Tanishk Choudhary (Roll No: 2601730254)
# Usage: ./ShellScripts/sysinfo.sh

NAME="Tanishk Choudhary"
ROLL_NO="2601730254"

LINE="=================================================="

echo "$LINE"
echo " SYSTEM INFORMATION REPORT"
echo " Name: $NAME | Roll No: $ROLL_NO"
echo " Date: $(date '+%d %B %Y, %H:%M:%S')"
echo "$LINE"

echo
echo "--- CPU ---"
CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
SOCKETS=$(lscpu | awk -F: '/^Socket\(s\)/ {gsub(/ /, "", $2); print $2}')
CORES_PER_SOCKET=$(lscpu | awk -F: '/Core\(s\) per socket/ {gsub(/ /, "", $2); print $2}')
THREADS=$(nproc)
CORES=$(( ${SOCKETS:-1} * ${CORES_PER_SOCKET:-$THREADS} ))
echo "CPU Model : $CPU_MODEL"
echo "Cores     : $CORES physical cores ($THREADS threads)"

echo
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total RAM : " $2; print "Used RAM  : " $3; print "Available : " $7}'

echo
echo "--- Top 3 Processes by CPU Usage ---"
printf "%-8s %-8s %-6s %s\n" "PID" "USER" "%CPU" "COMMAND"
# skip this script's own commands (their parent is this script)
ps -eo pid,ppid,user,%cpu,comm --no-headers | awk -v me=$$ '$2 != me && $1 != me' | \
    sort -k4 -nr | head -3 | \
    awk '{printf "%-8s %-8s %-6s %s\n", $1, $3, $4, $5}'

echo
echo "$LINE"
echo "Report generated successfully."
echo "$LINE"
