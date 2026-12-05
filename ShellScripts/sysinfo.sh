cat << 'EOF' > ShellScripts/sysinfo.sh
#!/bin/bash
# Author: Kunal Singh Thakur
# Roll Number: 2601010003
# GitHub: https://github.com/Uw6x6xyUjshe
# Description: Prints a formatted system information report.

NAME="Kunal Singh Thakur"
ROLL_NO="2601010003"
CURRENT_DATE=$(date "+%Y-%m-%d %H:%M:%S")

echo "============================================================"
echo "System Information Report"
echo "Student: $NAME | Roll No: $ROLL_NO \vert{} Date:$CURRENT_DATE"
echo "============================================================"

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
if [ -z "$CPU_MODEL" ]; then
    CPU_MODEL=$(grep -m1 "model name" /proc/cpuinfo | cut -d: -f2 | sed 's/^[ \t]*//')
fi
CPU_CORES=$(nproc)

echo ""
echo "CPU Information:"
echo "  Model : $CPU_MODEL"
echo "  Cores : $CPU_CORES"

echo ""
echo "Memory Information:"
free -h | awk '/^Mem:/ {printf "  Total : %s\n  Used  : %s\n", $2, $3}'

echo ""
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --no-headers | sort -k3 -nr | head -n 3 | awk '{printf "  PID: %-8s Command: %-20s CPU: %s%%\n", $1, $2, $3}'

echo ""
echo "============================================================"
echo "Report generated successfully."
echo "============================================================"
EOF
